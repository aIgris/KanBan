using Microsoft.AspNetCore.Mvc;
using KanbanBoard.Api.Models.DTOs;
using KanbanBoard.Api.Services;

namespace KanbanBoard.Api.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class AuthController : ControllerBase
    {
        private readonly IAuthService _authService;

        public AuthController(IAuthService authService)
        {
            _authService = authService;
        }

        /// <summary>
        /// Регистрация нового пользователя
        /// </summary>
        /// <remarks>
        /// Пример запроса:
        /// POST /api/auth/register
        /// {
        ///     "name": "Иван Петров",
        ///     "email": "ivan@example.com",
        ///     "password": "123456"
        /// }
        /// </remarks>
        [HttpPost("register")]
        public async Task<IActionResult> Register(RegisterDto registerDto)
        {
            var result = await _authService.Register(registerDto);
            if (result == null)
                return BadRequest(new { message = "Пользователь с таким email уже существует" });

            return Ok(result);
        }

        /// <summary>
        /// Вход в систему
        /// </summary>
        /// <remarks>
        /// Пример запроса:
        /// POST /api/auth/login
        /// {
        ///     "email": "ivan@example.com",
        ///     "password": "123456"
        /// }
        /// </remarks>
        [HttpPost("login")]
        public async Task<IActionResult> Login(LoginDto loginDto)
        {
            var result = await _authService.Login(loginDto);
            if (result == null)
                return Unauthorized(new { message = "Неверный email или пароль" });

            return Ok(result);
        }
    }
}
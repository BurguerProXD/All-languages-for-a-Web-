from nicegui import ui
L = "Python (NiceGUI)"
ui.query('body').style('background:#2196F3;margin:0;height:100vh;display:flex;flex-direction:column;justify-content:center;align-items:center;color:white;font-family:sans-serif')
with ui.column().classes('items-center'):
    ui.label(f'Esta web está hecha en {L}').style('font-size:2em')
    ui.button('Haz clic', on_click=lambda: ui.notify(f'¡Hola desde {L}!'))
ui.run()

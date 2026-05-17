use yew::prelude::*;
#[function_component(App)]
fn app() -> Html {
    let l = "Rust (Yew)";
    let onclick = Callback::from(move |_| {
        web_sys::window()
            .unwrap()
            .alert_with_message(&format!("¡Hola desde {}!", l))
            .unwrap();
    });
    html! {
        <div style="background-color: #2196F3; margin:0; height:100vh; display:flex; flex-direction:column; justify-content:center; align-items:center; color:white; font-family:sans-serif;">
            <h1>{ format!("Esta web está hecha en {}", l) }</h1>
            <button {onclick}>{ "Haz clic" }</button>
        </div>
    }
}
fn main() {
    yew::Renderer::<App>::new().render();
}

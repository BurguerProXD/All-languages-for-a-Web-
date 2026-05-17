package org.example;
import com.vaadin.flow.component.button.Button;
import com.vaadin.flow.component.html.H1;
import com.vaadin.flow.component.notification.Notification;
import com.vaadin.flow.component.orderedlayout.VerticalLayout;
import com.vaadin.flow.router.Route;
@Route("")
public class MainView extends VerticalLayout {
    public MainView() {
        String L = "Java (Vaadin)";
        getElement().getStyle().set("background-color", "#2196F3");
        setSizeFull();
        setAlignItems(Alignment.CENTER);
        setJustifyContentMode(JustifyContentMode.CENTER);
        getStyle().set("color", "white");
        add(new H1("Esta web está hecha en " + L),
            new Button("Haz clic", e -> Notification.show("¡Hola desde " + L + "!")));
    }
}

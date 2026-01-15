package com.lifesbalancer.servlet;

import com.lifesbalancer.dao.CartDAO;
import com.lifesbalancer.model.CartItem;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    private CartDAO cartDAO;

    public void init(){
        cartDAO = new CartDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException,IOException {
        String action = request.getParameter("action");

        if (action == null) action = "list";

        switch (action) {
            case "add":
                insertItem(request, response);
                break;

            case "update":
                updateItem(request, response);
                break;
            default:
                listItems(request, response);
                break;
        }
    }
        protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
            String action = request.getParameter("action");
            if (action == null) action = "list";

            switch (action) {
                case "delete":
                    deleteItem(request, response);
                    break;
                default:
                    listItems(request, response);
                    break;
            }
        }

        // Metodele ajutătoare
        private void listItems(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
            List<CartItem> listItems = cartDAO.selectAllItems();
            request.setAttribute("listItems", listItems); // Trimitem lista către JSP
            RequestDispatcher dispatcher = request.getRequestDispatcher("cart.jsp");
            dispatcher.forward(request, response);
        }

    private void insertItem(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        System.out.println("--- ÎNCERC SĂ ADAUG UN PRODUS ---");

        String nume = request.getParameter("numePlan");
        String pretStr = request.getParameter("pret");
        String perioada = request.getParameter("perioada");


        System.out.println("Nume primit: " + nume);
        System.out.println("Pret primit: " + pretStr);


        double pret = Double.parseDouble(pretStr);
        CartItem newItem = new CartItem(nume, pret, perioada);
        cartDAO.insertItem(newItem);

        System.out.println("--- DATA TRIMISĂ CĂTRE DAO ---");

        response.sendRedirect("cart");
    }

        private void deleteItem(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
            int id = Integer.parseInt(request.getParameter("id"));
            cartDAO.deleteItem(id);
            response.sendRedirect("cart");
        }

        private void updateItem(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
            int id = Integer.parseInt(request.getParameter("id"));
            String perioada = request.getParameter("perioada");
            cartDAO.updateItem(id, perioada);
            response.sendRedirect("cart");
        }
    }


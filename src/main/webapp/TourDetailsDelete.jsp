<%@ page import="java.sql.*" %>
<%@ page import="MASTER.Dao.TourDao" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Delete Tour Package - Tripzy Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-color: #ff6b6b;
            --secondary-color: #4ecdc4;
            --accent-color: #45b7d1;
            --dark-color: #2c3e50;
            --light-color: #f8f9fa;
            --gradient-primary: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            --gradient-secondary: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            --gradient-accent: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
            --gradient-danger: linear-gradient(135deg, #ff416c 0%, #ff4b2b 100%);
            --gradient-success: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            line-height: 1.6;
            overflow-x: hidden;
            background: #f8f9fa;
            height: 100vh;
        }

        /* Background Hero - Tour Theme */
        .tour-hero {
            position: relative;
            height: 100vh;
            background: linear-gradient(rgba(44,62,80,0.4), rgba(44,62,80,0.5)), 
                        url('https://images.unsplash.com/photo-1469474968028-56623f02e42e') no-repeat center center/cover;
            display: flex;
            justify-content: center;
            align-items: center;
            flex-direction: column;
            color: white;
            text-align: center;
            overflow: hidden;
        }

        .tour-hero::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: var(--gradient-primary);
            opacity: 0.15;
            z-index: 1;
        }

        .form-container {
            background: rgba(255, 255, 255, 0.96);
            border-radius: 20px;
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.15);
            padding: 35px 30px;
            width: 100%;
            max-width: 500px;
            margin: auto;
            text-align: center;
            position: relative;
            z-index: 2;
            backdrop-filter: blur(16px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            transition: all 0.3s ease;
        }

        .form-container:hover {
            box-shadow: 0 25px 60px rgba(0, 0, 0, 0.2);
            transform: translateY(-3px);
        }

        .tour-icon {
            width: 75px;
            height: 75px;
            background: var(--gradient-danger);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            font-size: 2.2rem;
            color: white;
            box-shadow: 0 10px 30px rgba(255, 65, 108, 0.3);
            transition: all 0.4s ease;
        }

        .tour-icon:hover {
            transform: scale(1.05);
            box-shadow: 0 15px 40px rgba(255, 65, 108, 0.4);
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0% { box-shadow: 0 10px 30px rgba(255, 65, 108, 0.3); }
            50% { box-shadow: 0 15px 40px rgba(255, 65, 108, 0.6); }
            100% { box-shadow: 0 10px 30px rgba(255, 65, 108, 0.3); }
        }

        .form-container h2 {
            font-size: 1.9rem;
            font-weight: 700;
            margin-bottom: 25px;
            background: var(--gradient-danger);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .alert {
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 20px;
            border: none;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .alert-success {
            background: linear-gradient(135deg, #d4edda 0%, #c3e6cb 100%);
            color: #155724;
            border-left: 4px solid #28a745;
        }

        .alert-danger {
            background: linear-gradient(135deg, #f8d7da 0%, #f5c6cb 100%);
            color: #721c24;
            border-left: 4px solid #dc3545;
        }

        .alert-warning {
            background: linear-gradient(135deg, #fff3cd 0%, #ffeaa7 100%);
            color: #856404;
            border-left: 4px solid #ffc107;
        }

        .btn-primary {
            background: var(--gradient-accent);
            border: none;
            border-radius: 25px;
            padding: 12px 25px;
            font-weight: 600;
            font-size: 1rem;
            transition: all 0.3s ease;
            box-shadow: 0 8px 25px rgba(79, 172, 254, 0.3);
            position: relative;
            overflow: hidden;
            text-decoration: none;
            display: inline-block;
            margin: 10px 5px;
        }

        .btn-primary::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
            transition: left 0.5s;
        }

        .btn-primary:hover::before {
            left: 100%;
        }

        .btn-primary:hover {
            background: var(--gradient-success);
            box-shadow: 0 12px 35px rgba(79, 172, 254, 0.4);
            transform: translateY(-3px);
            color: white;
            text-decoration: none;
        }

        .btn-secondary {
            background: transparent;
            border: 2px solid var(--accent-color);
            border-radius: 25px;
            padding: 10px 25px;
            font-weight: 600;
            font-size: 0.95rem;
            transition: all 0.3s ease;
            color: var(--accent-color);
            position: relative;
            overflow: hidden;
            text-decoration: none;
            display: inline-block;
            margin: 10px 5px;
        }

        .btn-secondary:hover {
            background: var(--gradient-accent);
            color: white;
            border-color: transparent;
            box-shadow: 0 8px 25px rgba(79, 172, 254, 0.3);
            transform: translateY(-2px);
            text-decoration: none;
        }

        .message-content {
            margin: 20px 0;
            text-align: left;
        }

        .message-content p {
            font-size: 1.1rem;
            color: var(--dark-color);
            margin-bottom: 15px;
        }

        /* Tour Details Display */
        .tour-details {
            background: rgba(69, 183, 209, 0.1);
            border: 1px solid rgba(69, 183, 209, 0.3);
            border-radius: 15px;
            padding: 15px;
            margin: 15px 0;
            text-align: left;
        }

        .tour-details h4 {
            color: var(--accent-color);
            margin-bottom: 10px;
            font-size: 1.2rem;
        }

        .tour-details p {
            margin: 5px 0;
            color: var(--dark-color);
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .form-container {
                max-width: 95vw;
                padding: 25px 20px;
            }

            .form-container h2 {
                font-size: 1.6rem;
                margin-bottom: 20px;
            }

            .tour-icon {
                width: 65px;
                height: 65px;
                font-size: 2rem;
                margin-bottom: 15px;
            }
        }

        @media (max-width: 480px) {
            .form-container {
                padding: 20px 15px;
            }

            .form-container h2 {
                font-size: 1.4rem;
            }

            .btn-primary, .btn-secondary {
                padding: 10px 20px;
                font-size: 0.9rem;
                margin: 8px 3px;
            }
        }
    </style>
</head>
<body>

<div class="tour-hero">
    <div class="form-container">
        <div class="tour-icon">
            <i class="fas fa-trash-alt"></i>
        </div>
        
        <h2>Delete Tour Package</h2>

        <div class="message-content">
            <%
                String id = request.getParameter("id");
                String confirmDelete = request.getParameter("confirm");
                
                if (id != null && !id.trim().isEmpty()) {
                    try {
                        int tourId = Integer.parseInt(id);
                        TourDao dao = new TourDao();
                        
                        // First get tour details to show what's being deleted
                        ResultSet tourDetails = dao.getTourById(tourId);
                        
                        if (tourDetails != null && tourDetails.next()) {
                            String tourName = tourDetails.getString("name");
                            String location = tourDetails.getString("location");
                            String description = tourDetails.getString("description");
                            double price = tourDetails.getDouble("price");
                            int duration = tourDetails.getInt("duration");
                            
                            // Check if user confirmed deletion
                            if ("yes".equals(confirmDelete)) {
                                // Perform the actual deletion
                                boolean deleted = dao.deleteTourById(tourId);
                                
                                if (deleted) {
            %>
                <div class="alert alert-success">
                    <i class="fas fa-check-circle"></i>
                    <strong>Success!</strong> Tour package "<%= tourName %>" has been deleted successfully.
                </div>
            <%
                                } else {
            %>
                <div class="alert alert-danger">
                    <i class="fas fa-exclamation-triangle"></i>
                    <strong>Error!</strong> Failed to delete the tour package "<%= tourName %>". Please try again.
                </div>
            <%
                                }
                            } else {
                                // Show confirmation dialog
            %>
                <div class="alert alert-warning">
                    <i class="fas fa-question-circle"></i>
                    <strong>Confirm Deletion!</strong> Are you sure you want to delete this tour package?
                </div>
                
                <div class="tour-details">
                    <h4><i class="fas fa-route me-2"></i><%= tourName %></h4>
                    <p><i class="fas fa-map-marker-alt me-2"></i><strong>Location:</strong> <%= location != null ? location : "Not specified" %></p>
                    <p><i class="fas fa-calendar-alt me-2"></i><strong>Duration:</strong> <%= duration %> days</p>
                    <p><i class="fas fa-rupee-sign me-2"></i><strong>Price:</strong> ₹<%= String.format("%.2f", price) %></p>
                    <% if (description != null && !description.trim().isEmpty()) { %>
                    <p><i class="fas fa-info-circle me-2"></i><strong>Description:</strong> <%= description.length() > 100 ? description.substring(0, 100) + "..." : description %></p>
                    <% } %>
                </div>
                
                <!-- Navigation Buttons for Confirmation -->
                <div class="mt-4">
                    <a href="DeleteTour.jsp?id=<%= id %>&confirm=yes" class="btn btn-primary" 
                       onclick="return confirm('Are you absolutely sure you want to delete this tour package? This action cannot be undone.')">
                        <i class="fas fa-trash-alt me-2"></i>Yes, Delete Tour
                    </a>
                    <a href="TourDetails.jsp" class="btn btn-secondary">
                        <i class="fas fa-times me-2"></i>Cancel
                    </a>
                </div>
            <%
                            }
                        } else {
            %>
                <div class="alert alert-warning">
                    <i class="fas fa-question-circle"></i>
                    <strong>Not Found!</strong> Tour package with ID <%= id %> does not exist.
                </div>
            <%
                        }
                        tourDetails.close();
                        
                    } catch (NumberFormatException e) {
            %>
                <div class="alert alert-danger">
                    <i class="fas fa-exclamation-circle"></i>
                    <strong>Invalid ID!</strong> The tour package ID must be a valid number.
                </div>
            <%
                    } catch (Exception e) {
            %>
                <div class="alert alert-danger">
                    <i class="fas fa-exclamation-circle"></i>
                    <strong>Database Error!</strong> An error occurred while processing the request: <%= e.getMessage() %>
                </div>
            <%
                    }
                } else {
            %>
                <div class="alert alert-warning">
                    <i class="fas fa-info-circle"></i>
                    <strong>Invalid Request!</strong> No tour package ID was specified for deletion.
                </div>
                <p>Please select a tour package from the list to delete.</p>
            <%
                }
            %>
        </div>

        <!-- Navigation Buttons (shown when no specific action or after completion) -->
        <% if (id == null || "yes".equals(request.getParameter("confirm"))) { %>
        <div class="mt-4">
            <a href="TourDetails.jsp" class="btn btn-primary">
                <i class="fas fa-list me-2"></i>Back to Tour List
            </a>
            <a href="AddTour.jsp" class="btn btn-secondary">
                <i class="fas fa-plus-circle me-2"></i>Add New Tour
            </a>
        </div>
        <% } %>
    </div>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/js/all.min.js"></script>
<script>
// Add confirmation dialog for extra safety
function confirmDelete() {
    return confirm('Are you absolutely sure you want to delete this tour package? This action cannot be undone.');
}

// Add loading effect to delete button
document.addEventListener('DOMContentLoaded', function() {
    const deleteBtn = document.querySelector('a[href*="confirm=yes"]');
    if (deleteBtn) {
        deleteBtn.addEventListener('click', function() {
            this.innerHTML = '<i class="fas fa-spinner fa-spin me-2"></i>Deleting...';
            this.style.pointerEvents = 'none';
        });
    }
});
</script>
</body>
</html>

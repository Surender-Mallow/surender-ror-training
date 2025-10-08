class JobPolicy < ApplicationPolicy
    def new?
        user.employer?
    end

    def create?
        user.employer?
    end

    def edit?
        user.employer?
    end

    def update?
        user.employer?
    end

    def show?
        true
    end

    def destroy?
        user.employer?
    end
end

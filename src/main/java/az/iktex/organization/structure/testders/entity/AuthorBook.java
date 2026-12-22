package az.iktex.organization.structure.testders.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

// Tapşırıq 3 ilə müqayisə:
// üstünlük - ara cədvələ sonradan sütun (məsələn, müəllifin rolu) əlavə etmək olur
// çatışmazlıq - əlavə entity yazılır, kitablara birbaşa yox, AuthorBook üzərindən çatırıq
@Entity
@Table(name = "author_book",
        uniqueConstraints = @UniqueConstraint(name = "uk_author_book", columnNames = {"author_id", "book_id"}))
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class AuthorBook {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
    private Long id;

    // cascade yoxdur: bu sətir silinəndə müəllif qalmalıdır
    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "author_id", nullable = false,
            foreignKey = @ForeignKey(name = "fk_ab_author"))
    private Author author;

    // cascade yoxdur: bu sətir silinəndə kitab qalmalıdır
    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "book_id", nullable = false,
            foreignKey = @ForeignKey(name = "fk_ab_book"))
    private Book book;
}

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686022;
	b=O/ERIusXZAk4seadsBXDE0xUZ0aNhlYvB+kPN7D7doP8L/M+k3eRiWCQRtoziFFUmRBU
	 c16Pbk34FsvdC47OC6CagOMayv1joCQ5hp7aqyvaer4rqGQWCtBo8fKwOgvvymCtAMdqZ
	 BRgGZa2IYVsSJXeA5WmMANkMBVFduM83laYnUflrMuG7+VSmJEWeWgIf3TIk2E5IrFtC6
	 Au7GQZO3uHI1mKy1NocmHS47r0hqzttqyZuD5bVISY62OnzTGS7VEjXjTq8A2LH76WC07
	 7OPcMljP1Ug3ANkgudnXgCg4cCA1HemJEGhWoiWBBrhS6j4oIkcFj9PgjsVUyDNO81Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686022;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=PbO5praPez/HLzJJgFN3z32D0/Q4ep0Pilwh5uyfjd4=;
	b=hs26njx7ee34oUE+WU8oO/k1wJ6aIaMhS43Ai+2AVjJZnPORyPw3goIS9Hi5Cu1DO/gp
	 gzQDJPtPL/xNiRjLWRlFThdNK2fHu01oRklTXgkIvF9zfqxiouh7RyxzGNdOtkuuig8Ta
	 Op9e62Ik+5kIOSEPe3nnuZZfxYX2OOLzUY8hUxHIvkRDIq2HBXI9XbUKWNCbP1bAC/eZ1
	 YjYZzyRHoA9lsx81eboR/O5x+OvTF6/Bz0AzFpWEEqvZJSIz/fMGca4qqoqzEGhOOnfUl
	 amdJ4fyMkpcMauoBlTlOY/btonIe5N6BF5y5T+SHxun0V6Xzu0tA/z3Tp87SCDe30sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itbs27+U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 774C6606A32F;
	Sat, 19 Dec 2026 13:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itbs27+U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 533551F000D9;
	Sat, 19 Dec 2026 13:13:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797686021;
	bh=PbO5praPez/HLzJJgFN3z32D0/Q4ep0Pilwh5uyfjd4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=itbs27+UNJb7LO9CXV3zoP0hN5GKDfzyAhLkYaYNkdWMIZ+aCNn/DIzhR1dVcWwDY
	 XlypgNngZFCG1y2lSXqW4D5g6+CEWKL+HTIE7dbSEHV/Q9Bpq3LhJtMvjK9sx2sABw
	 VshDOKImqR3kr5WzzLa+z9RsnWDZVl6eZ7GIfOFNBmnNPKUCbxKyUMGjbECK1YeHdF
	 kzNfSsKcQo1z30Q02yP5w29lzqDN8pWNUAwUbsoq+2b97UbabKIy4n+UHON7hBjAeF
	 VP3YX2u9ut1Cx3cZuOXJEY7UGJ9kIJkSV+qNxWxQbiO1y5+FV/LCWtpKwknL0Wc3NT
	 G5P5FoG8DXcuQ==
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Christian Brauner <brauner@kernel.org>,
	"Linus Torvalds" <torvalds@linux-foundation.org>,
	"Jeff Layton" <jlayton@kernel.org>,
	"Chris Mason" <mason@kernel.org>,
	"Josef Bacik" <josef@toxicpanda.com>,
	"David Hildenbrand" <david@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	"Alexander Viro" <viro@zeniv.linux.org.uk>,
	"Jan Kara" <jack@suse.cz>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-mm@kvack.org,
	"Jens Axboe" <axboe@kernel.dk>,
	"Heiko Carstens" <hca@linux.ibm.com>,
	"Vasily Gorbik" <gor@linux.ibm.com>,
	"Alexander Gordeev" <agordeev@linux.ibm.com>,
	"Christian Borntraeger" <borntraeger@linux.ibm.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	"Eugenio Perez" <eperezma@redhat.com>
Subject: Re: [PATCH RFC 73/83] selftests/splice: test splice() from a socket into a pipe
Date: Sat, 19 Dec 2026 14:13:32 +0100
Message-ID: <20261219-symbol-geohrfeigt-spotten-06d1de19bd48@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278617@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-73-363587629cf2@kernel.org> <sashiko-outbox-278617@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1102; i=brauner@kernel.org; h=from:subject:message-id; bh=etoHJTTeQdRYwy0a12NJnJhOkxwtmu/yhlOvRMcZCB4=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoL8jJ61q/mxKmOYcKKgBKdEo1pWjYK91JbJR cOc6bj8DU6JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaC/AAKCRCOsFbVPuyx LYiQEACMJi1hY+YbITLa0nUmY3XsNsOGN7//3CuYtVIfm+D7YNUUpWodjI9yQgOOeew+c0gc0yh EnGy3tj9zCM2yaIUxaMZ+EpEEyfobikR7WFWvemXMdk82h29os7PUloCNHOVC8ooX/6usZhxbW2 dq7XBABg2vC3k8nNVda3mQc0EQLiovSvsBHQzkDkO3A1T6QXQC3AIytexmyQO44ZOYSPRZTjOGc CYeOoIgL8WA6EF/20JRn9mAqdjezjw4nvLchmJe2+GxVJz20LxXvBq6tiDzj62PwN1Fqz/epvDq NH7OduX6Mua9c8NJws1gdpfh2lclp9gtzgTbRq56Y8oMwQJOy7IKcmDb2RTRL9q3cOi2TFl8wNr /CGiSxJ9wtF9Ejoo08yDZ+zH3ZQDrIWDIz/7R6Q9mqsebME2rYzEGl9p8buW8OE6q4a1OOpns1m /VEXbWf9mBrbLfSALiMeYUWXZopyJ09vPyvJiPUMAndHGKkYh4nUhQKs5SKdFs2DN0fBWvbZUUN 1ZlbTnKZeOAwqosWrfVds3/bnxhXNhKmbzGHpj9ePI6OoXXoNGyJ8sTi7Ks+PBWVKkeZxPOTkMv aYmmUv80tKVQRsWQb8ezzmccnQDOmUpVNSmdt1a7GhC/3AxeHXBoDwLiE/fFQbsF2++iARYOIwF g438FrxrEw
 5sb5Q==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 08:07:26PM +0000, sashiko-bot@kernel.org wrote:
> - [Medium] selftests/splice: SMC UEID leaked globally on setup skip,
>   fail, or timeout

Will fix. It doesn't break the smc variant though. That one works with
or without the fallback.

> - [Low] selftests/splice: assert instead of SKIP on pipe size or socket
>   family limits

1 MiB is the default pipe-max-size so that works without privileges. And
INET and UNIX are in the config.

> - [Low] selftests/splice: KCM lower TCP fd self->aux left open in
>   close_* tests
> - [Low] selftests/splice: rcvtimeo_second_reader() accepts spurious 0
>   return
> - [Low] selftests/splice: leaked fds and mmap on error paths in test
>   helpers

I don't think any of these are worth caring about.

> - [Low] selftests/splice: orphaned child blocked in splice() on
>   reader_leaves() fail
> - [Low] selftests/splice: send_often() stalls 16-18s in
>   rcvtimeo_second_reader

Will fix.

> - [Low] selftests/splice: unaligned netlink reply buffer in smc_ueid()

The other netlink selftests do the same.

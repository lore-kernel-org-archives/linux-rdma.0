Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685879;
	b=xIbescFVN+DZnUq/6X/PdtniLOKCwZyPK8MFXJdm0/MAso15KHu+pbuxMO7rCZV0Er6W
	 Oi2Dy5wfFGmjd2JDY5rT58NEjebgiqedt8mcnM6MDqS7PhZjFgMkYtuet0rfaJcrTT2nz
	 sttNClD8WOe2Nm7IvknVaHNaHQ/uc8P8Rx+ZjfM0NrBFgZvjhOpRFWtvsxLxM8mQ4Tf0J
	 qnWJp0uej3TgGCcq8puhIrAuf3etye2jLEKmS2Hz2v6TTmYRIuNAUb6JFO2QcRKzjVZz5
	 sFHSRsn/s1vilfDieZns4oRa87tvfjxgqpgwJQED0CqoHGg6BILOy5P5lOQ5fSeHryQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685879;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=38x18RD/I2Vkq6jwmtqOwF3sg4nja98WaLuDC6+IbNg=;
	b=N310mqyXqamA8SxQGdlPWMZR3DZ3cc3fsaIGesB5WDkoJcYbxpCkhM3fjVSYJjSUefDi
	 hXvYCCTi/qHyTsZ5F1Ejb7NQh0ho9M49r0NY3I4RvxGRsVbPu9HLWnJOIAMOj/3xSG2+q
	 1xN2p/A/gn2bSET0ltQef+7tGujPop8De8Z7Pe134WcfFtjvCgS7Mx/a1EKFIfx7XTy7y
	 oKSsqnHboA2KqdjqcaORtUp+TOx45FfbGlnmE2IIZ16Er7GMvSTqJMwZtzso0rKaybiBu
	 AB5M/cK2Q9qqE9DtfysbB8d9DSd1fN9Nj0OKaeuKVvYmM5sN+bBE5wEG1vg3lm7tz8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXtg29yS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D54606A32F;
	Sat, 19 Dec 2026 13:11:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXtg29yS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 711961F000DA;
	Sat, 19 Dec 2026 13:11:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685878;
	bh=38x18RD/I2Vkq6jwmtqOwF3sg4nja98WaLuDC6+IbNg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iXtg29ySIHx5WiQlTBlQP4qjKpsTyjLoCpkm8xef6vfaDCMD9Qr3b/qqbFC34rlRU
	 BFD1hNwWhgQ4O5+gXq6XJnQCXT52rQCgWHcdZsp5AHhBRj1mB2JRiS+QG8tPnW2n+M
	 xxFW0ua1uK0DYEfp/TiBJcP3OE5+gKjI//QjtyQsWcbryPZMHy/S1Jz9JTT4SAihkl
	 YkkpKI2og+qkU7Fnom8o15ap/CpFmVp8U9RaOQGF1oSC2kpuAn+9p+v98cAOoHibRx
	 2OUqUBJ9MDyHOC0vpq7MxmimTVacLNPi4e6oxK7NC35veCGFc9cxfRbcweb1CJhnPs
	 4Vnk4l+Mz86gQ==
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
Subject: Re: [PATCH RFC 64/83] pipe: bound what is copied under one lock hold
Date: Sat, 19 Dec 2026 14:11:08 +0100
Message-ID: <20261219-wortwahl-zeitbegrenzung-etwas-be90f9f525ae@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278605@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-64-363587629cf2@kernel.org> <sashiko-outbox-278605@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=530; i=brauner@kernel.org; h=from:subject:message-id; bh=38x18RD/I2Vkq6jwmtqOwF3sg4nja98WaLuDC6+IbNg=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoJtWSty4YzavLSYnV1YQCaWSv2UzhaYUq7Me rNB4dqu9bSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaCbQAKCRCOsFbVPuyx LWyPD/4lid1L+Mqr4IrSM9AG1CUBd5/6HHg6NbHpxFtEIdZrdVYXPBNTTPH3LpYxCFbECHk1YF+ sXiY1vFnW8RmhB/i5LkZhobkkuD2vA/KqmJdlm641qYUQq3ukgaSsmf6mTcS26BPziq0wbYMBMy m7cPhHAGY3MYU309J1vSDMaLGm1mhv47ZTtukBSXxsUI78ThO31xanmjtb4AhJMTxm/b0DxOcYR VQGp4CyDcsM3rtF1uICD0Lu52H0oYvhQUO7Yct3+OK2gZKdbQ0WO8CB78LsbzQrjCSPWM7yJq+a BnKr+Q8+XZDc8n08+ogkBEGWNwyAAkqSb683nXgvDzWEjDmNZQ6NpBd9DlJOM7MVCoX92WX+B08 ZbpRWu3U3KZPg33r6HleaZAaK5MzqGiHfnLVx4NvWJsS23N4krr8gHHTeuFcL7TSQXt1O8bnWSb wGdSo7s2GcLT11YkE1YP862peJAHGIR+xyTDBAvMpqy+7PDnAMj2aui+XOcZkMG/NwV4fQXXMMh QotTPCnr6MOBA44kE5PDOMwXC3aVQkLhDV8dri0cJ2p6LpVz7GFn7q5oIX50OzAziBIwCsckEBi mQis+a/KGAZ7REGCNJDqz1mrR7WPNVW4p09BFUKv0JczjuzlQpBenrnOJaS6zrrS3anGWgkrbWP 0KUb+MymATs
 JQPg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 08:02:05PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can this overshoot PIPE_HOLD_BYTES by up to PAGE_SIZE - 1 (and similarly
> in vmsplice_feed_user() with sd->num_spliced < PIPE_HOLD_BYTES)?

Right, I'll only copy a buffer with the pipe locked if it still fits.

> [Severity: Medium]
> Does sending every fault-free write above PIPE_HOLD_BYTES through
> anon_pipe_write_unlocked() introduce hot-path slab allocation and
> lock-hold overhead on resized pipes?

Intentional.

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685957;
	b=t1Zhjnre7uwozP1JZJGrAs2Z2UTjm0/1UgeaZ6ybCFVaOTvGDSYzV53kGkjdIUhL21h/
	 CXJAtad6J1Bz65u/ck3783YHvwL/xvVvmQdnFvVa6t+7eaGbg8hxwUh3KPp/6h0mzQXKq
	 P9K1cz7wn0bYtc/1wYoWlzlxxRn8zddSSukP6gFtEYyxGPUtNJ7D8r/N7uAiTYvEER0iX
	 40q1VGXt+qoZxeIMangQX+mVWcpOGCeBw6OSrE5q85qaVZa+33ZjrkYI/PpwdCpJJ95La
	 n9OP4AiWkklHRJGuVCgk2gLHouTC81ix2Mm9/2yKxVP9dsbxpH1B9Fq6IGiud6EDWpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685957;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=h5d2f9KNcP6jgj2BqDO/tcbNVMTfdfJ2JhJV0WQgSrk=;
	b=EfOgBRGFCKjcxBnib9m/yx3IEuycRbSwYbrvSxRLLTgSR7WCSBu0j2xlEBB9dwUZkfV0
	 fkBkEe1bLPWS68PFX2FUIsmCJmcXA9o6Le0UKQz4Cm1bt1CJDCcXKlvRv9lDsETxeGpt/
	 oj3SxnwmNbpeVH8KPRddSzF/yJWQqxx9NXCpwtfOd+OEr1cAcI0KxqDAiMMMGfROzlWxc
	 X2X2uxQitsoVfiK8xInvYf/6E6gfqsqjcIYsNthCBjE+Pea+BmRuFvATfy4ixR51ZI08Y
	 5heVv8nM7t3RGFiD30TbdsopsQ5qaHTihV71AMcUqRIoKa/5Jk2K0eUs4XbezpnXhSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZnV43nFY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17D6A606A32F;
	Sat, 19 Dec 2026 13:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZnV43nFY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C6A21F000D9;
	Sat, 19 Dec 2026 13:12:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685956;
	bh=h5d2f9KNcP6jgj2BqDO/tcbNVMTfdfJ2JhJV0WQgSrk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZnV43nFYOacTAxzk90PYEgId10LSH7L+ooTjoLR6BbH5b4NTinS+c6bxEhvbjJXye
	 R/eu/BmBW4PWxaL6C9fNveEcWZbVmSPQ3os8hKIIow/fRupikDja//vklGmUGINMGx
	 kHDEz0u10e1ZwxzkK8At6N3Gn9fC6c7OfXahAzMfNbvJf2EXjWB8A/nFaiAtOCOLdc
	 uNh0EYfqalmMLcE1l8LPW11wibj6g0elWc70ld/slaW6UTwyqc6s5b/0bsph17Pc9W
	 SIfJANtkpQHGqw2sMlzbkKzuLtZiHDEv6azzv5FhVJpLuRYX1A+Pn/F08XawjODEAD
	 CpFCrVmkkUcRQ==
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
Subject: Re: [PATCH RFC 67/83] pipe: turn the pipe lock into a spinlock
Date: Sat, 19 Dec 2026 14:12:27 +0100
Message-ID: <20261219-angleichen-teigwaren-wellen-839258e18f1d@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278609@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-67-363587629cf2@kernel.org> <sashiko-outbox-278609@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1521; i=brauner@kernel.org; h=from:subject:message-id; bh=h5d2f9KNcP6jgj2BqDO/tcbNVMTfdfJ2JhJV0WQgSrk=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoK899RipZP9BhmC4GQlrokKJCqg2wUFu8P3k HGnFJnE7EyJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaCvAAKCRCOsFbVPuyx LYb5EACOGM4vEjbEYQ+YI8diumNo1HnOY1j/7LE6fUIc/oInWGWMe+ekq2y5xOZ9oSJEnmSidi2 aAAtYv+tYvKL4Dmiq4kEAU5s7/gfLTu2X1td5li2P58/GqwN7ebnKr57Or38O1oOjrElYjtl8Iy 0/tWp6vOAckKe+R+M7DoVyA7FiFxc1FB05lA4XXSbm2VpqCp/tcG6UYS5H3xXkM/Qz/ea2Ra2Ky WmoCYLLQ2pXV+xwjutEMUEDHwPlPek9YOKLpvblyjqGmluSuXtIPIFMGKKB2fxnUodFrIVmC1lM DiJuydvCOpiFGPSQ94rmuZa/n6lCL95s2CSjJocBcClVeFxXmKs0axBcBwiKbiMzz9F/Yyk6Akh FeSKOfqSHSiUYO5z3GECwca/JRvHwxeaqVciPmXLPM+/w8FqGUv6axJqsmuyCt6FZo69mGALucI fTzn8bkVjmI0hRqg9V6LtRXW/xNg/scjh25j1stPg3+bd9swpllU2SEAl7AiZc8R2/GMfPJxmd3 hx2JHECNi+SjrygGgc0aHZbt/R2o+q+2IryW4mQjmhhtYLFygeQOdmnmEG+sN2eRzRfys/2yxLO MykWd0zm09pCwisCkiB+ASOGyIOhOglhSSdLibrZGVNoYDIA/arpjh/QYtlKPCpa4zGrL9yadx6 ygaulkI2If
 ZaaVA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 08:04:35PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does non_block_start() in __pipe_buf_release_nosleep() trigger
> sleeping-in-atomic warnings on CONFIG_PREEMPT_RT?

Right, I'll skip the check on RT.

> [Severity: Medium]
> Can pipe_ioctl(FIONREAD) hold pipe->lock for an unbounded ring walk?

Yes, that's known. A pipe can't have more than 256 buffers without
CAP_SYS_RESOURCE or a raised pipe-max-size.

> [Severity: Medium]
> Can anon_pipe_read() and vmsplice_feed_user() copy and release far more
> than PIPE_HOLD_RELEASE buffers in one pipe->lock hold?

Yes, I'll bound the buffers they release too.

> [Severity: Medium]
> Can splice_pipe_to_pipe() and link_pipe() walk up to ring_size small
> buffers while holding both pipe spinlocks?

Yes, I'll count buffers in both loops.

> [Severity: Medium]
> Does port_fops_splice_write() in drivers/char/virtio_console.c copy up to
> 2 MiB under pipe->lock?

Right, I'll cap what one call takes at 64k.

> [Severity: Medium]
> Can rollback paths in vmsplice_link_fast() and anon_pipe_write_commit()
> free up to 257 pages while holding pipe->lock?

The vmsplice() one only drops references on pages that are still
mapped. And the write one needs a race with another writer.

> [Severity: Medium]
> Should splice_pipe_to_pipe() and link_pipe() bound the number of buffers
> processed per pipe_double_lock() hold rather than only the byte count?

Yes, I'll count buffers in both loops.

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685476;
	b=AiNlZJqIEai3Mmv5GGE5jxHCj1bv0G4pA09ySakvkAN7lGFS9xbhjpft2fdcP2Ga9YpT
	 fGIQlq7zNzeaqkZv9rJuvZqSBqImiN9HEc3astUtV2ZZxje7so0Qb8g2KkPJnITHV88VE
	 l4q0BPJkc4J/FyNvJDhTakOtitlNQzajmwVah9U7ROt+6GdGhiLohaWJGhELIUucCslk9
	 pGR+LyWIl4h1SDOAiOQulRTrzXXgMHVs04ooR55CadGxKjWMqfxYVd4RID3v5UetJDPA5
	 xIBJUdhXJGFfa5gnPnuXPEpgg9iz9Je8zwBXSkzANnl3+9kOGjjtbHQCxgRMS1XrYtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685476;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=HOBmMrcj6ZiYLD3oOB67WP3juZ7a+37IZ5qT2vamxeU=;
	b=vGp3Nr44ovT2015qsuCiY5Nc3C2je4moKTI59kysmLctpT572aY4Dog6G1CM+Od0Lh5F
	 hNh9isWOEkDOogBxg45o+zW5QpGaxD/2bvEUFOQN8q41Hys1gXOv5erWid5VT2ybvpiKD
	 reXmkJENEX+hexMLoY+E+7yIHFcf4LMkdn1eUiwuQ+OnnE2tj6PRlSSMwklpZn2/QzmwR
	 t40Z3uPB5zK0Wfr6Boj46HkQjyIUobIlYaC1+pyRl1dmLdOSxXwWSlCjIxvdJyX09RB7O
	 cKeRoY+BBz8wzdz2IWK8xyALnSaUECD6GnmMlOYGxSf5BYChNTG4lHK4CipzwMhw1ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IoFJ2lkO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 138BE606A32F;
	Sat, 19 Dec 2026 13:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IoFJ2lkO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44E511F000D9;
	Sat, 19 Dec 2026 13:04:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685475;
	bh=HOBmMrcj6ZiYLD3oOB67WP3juZ7a+37IZ5qT2vamxeU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IoFJ2lkOqCY86BGD2OXhf9kXOXZdz98pN/zmxaeGUXP+3kj3fFLDScvKqHgqk0+2+
	 ZnQCXgP7hIQs9Yr+I9lSKMRNnf2X+cA9uDuz3UP0Si40tD7ODiHKL3DIaUFLZXmzha
	 x/eTuH+MOmWCijgmschnlBEaCVNLB1lTHspwPdfq2gaB85rAp1hy9htO8awopimxwt
	 u/ryMzHM0vT1KNK34SUn9PMtT+NrLeXV2+Ml/TUujlVUjGN48bD83biyckrVEx8qZo
	 W4Uab/cLBaHm3/v5ePZPR8u/tmiPQU/XvpjwBPUEhznoeTYXUTYlMjeFZBWXla/3Pd
	 xDDkRF5QQJnbg==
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
	=?utf-8?b?QWhlbGVuaWEgWmllbWlhxYRza2E=?= <nabijaczleweli@nabijaczleweli.xyz>,
	"Kir Kolyshkin" <kolyshkin@gmail.com>,
	"Heiko Carstens" <hca@linux.ibm.com>,
	"Vasily Gorbik" <gor@linux.ibm.com>,
	"Alexander Gordeev" <agordeev@linux.ibm.com>,
	"Christian Borntraeger" <borntraeger@linux.ibm.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	"Eugenio Perez" <eperezma@redhat.com>
Subject: Re: [PATCH RFC 33/83] splice: read into the private pipe when filling a pipe from a file
Date: Sat, 19 Dec 2026 14:04:25 +0100
Message-ID: <20261219-krabben-geknackt-epochal-2285517035a6@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278577@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-33-363587629cf2@kernel.org> <sashiko-outbox-278577@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=940; i=brauner@kernel.org; h=from:subject:message-id; bh=HOBmMrcj6ZiYLD3oOB67WP3juZ7a+37IZ5qT2vamxeU=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoDaruO+kK0j/06KJhKgytz+yYplA2YC/phVH okyNTxht+yJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaA2gAKCRCOsFbVPuyx LeNxD/9jd9gnSIihx++hiVpvwvkEXAYkbuh6rECTXgSnab2rVy9URKKMpBrZoqzAKDV3HJ7sljS LuxIg4htMERDKrtTr5Y0Tm1lsepUpjiM6wrgKlDmfzRNqud7bZIKAGoO6apvOmE09TY4FBwb6qG kF4BC9fORPrH6pzX6GSX/6aiofFpqQ+nryorMFFTGIQ4Y+d01HRrt2TvMxDZ9kUBC1X+sFLF2+S tPUyzxWnZEXLCLWQZokR0ZNu/eQIChJNjrVysx1xXLAZbZpslpgk3q3EPC8OEVFgjjwXxUDp6wk e+C8cWV8CY4OE09lroo0DoN328DaTZQM40UOBnRf1eCbm5mJUe2/W8J+YSD/oQU3bu8F2tIyHX2 GN5aA+g2/+4uAm91c7Qp69hwbQA3SwCSwpHnJCLOyL4YMBGjpuQqP8qArE2pUYIoIY21KrOSrKx Kmvzid5M5AZLsO3lS1KDVB6MedmgpU6SoZxK3jm3/+zCopTHRKnD4OHjw8WzLuX836g6tSxx3xk ug/4PQFKVtSSq+3JXh3aczAPihW8lv1V944t3Rmf2Tv31VT+oRsLL+CqyzXwlhO4DzK6ilxaitL c1jPYJWGK7cwAJp93D2SORsEEX4nIScqGrm/rzSDScEKqL9+OH3Yfvg9ip5LL1I8hSdpmuQ89+M vi2WMCoyfDh
 WNgg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 07:49:53PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Does splice_read_slots() under-reserve slots for /dev/fuse scatter-gather
> direct I/O writes?

_Maybe_, for /dev/fuse the number of buffers doesn't follow from len. It could
use all free slots of the pipe like on mainline. But I hate this FUSE codepath
with a passion and it should be git rm -rfed.

> [Severity: High]
> Can the PIPE_HOLD_BUFS (256-slot) cap in __pipe_reserve() break splice()
> from /dev/fuse on pipes enlarged via F_SETPIPE_SZ?

Indeed. Good catch! /dev/fuse fails instead of returning a short count
so it can't be capped either. Same fix as above.

> [Severity: Medium]
> Will setting PIPE_NOSPACE right before pipe_end_reserve() unconditionally
> take wr_wait.lock on every short splice when opipe is not full?

Intentional. That wakeup is the EPOLLOUT edge an EPOLLET caller needs
after a short count.

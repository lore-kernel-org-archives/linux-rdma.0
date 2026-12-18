Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624829;
	b=5onh/PQG3xfwVjZEWoIKM/0qQlURgoW9hcLlqlCOMmxQlQrbjrhChj3HlT7OOh5qJynp
	 3+jKvQ39ANRc4d4jxRIyaXdgW9RKX07r789W2x545KxQrbt30vbRfa/IBhsDyG7X+wOgq
	 /k+R+oi1fYIGgEw5xJIECgcmeEKtLAa/j+7mBmfeRiuuGJaSaSgrFO7Pus8Lh2b/VCPWP
	 HrBFVNwNkEQYN5+jb3WSWXXxA1LJf5IQcASGPgh7RKjg6VEl6B82ja6ro6ZZx+4kj2OOQ
	 KnngXNUiLNzV3yHIEFw5qGxK5ExGXd9gKlH6tOJk2DuZoktiIXrG4TtDIaRGq2ZY92g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624829;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LwhxdTdXuBmwVbkEta5T/RySrKe4PSKlZdUqyD2IUEs=;
	b=Lypl30oRmUlqWtJ0SWhnb1lic8WtCOcCOTyITrXVOpNvJOgQ79EywxndLzaRWjA+rk9l
	 CtEC+BsRc517ZMrvXa1HMMved8BYuZ9UKKeuLbi4FALvDsHHfPdSfLytXdYRVhGPBw3JI
	 ra7qwdXfNkGGXPwqYTlzg7l0b1NRjCPRbyk1II/nRJIFKUEdCjujy9gRb9nq+gLlW8rpv
	 Qqr1Jxz0H5FTcdLp6KU6itb60pkAx2xDS5CixTY0K7CxXtsYoYGKO4wWl87QYcFFqddGB
	 Q+ZxhESJBvxqmM3nwCgBimiFRjFgNKK1lStml3yKt+mEhIYNqWcGm9w+vrmURnRoBnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HePos9E5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99089606A32E;
	Fri, 18 Dec 2026 20:13:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HePos9E5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA4BA1F000DA;
	Fri, 18 Dec 2026 20:13:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624829;
	bh=LwhxdTdXuBmwVbkEta5T/RySrKe4PSKlZdUqyD2IUEs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HePos9E56dlCerOzKxebKL/jb0MK/hBxKTChl29Y0MvPnpeuNUQKfi0PNfr2rM1xZ
	 l5uZmPy5mBxYnaDJ53JCq/nCT3p09Hw70A0YRyIiuCrvio8zQEWpOjdVNvs59S9Pfj
	 A1IRs0pVioln1aJxukxRj2BqAH5Rap+Pl7ijZX+uhlttSDJZUkTEkxIghn+rAJAjnt
	 bvRiv9VPwDViApBtDB8gaynz+MV56N82pm/0+JMjM+3uu1eRWLuXCuLtHTpL2anr7l
	 Q3Pa+QYQyynjgnG6pJttPB0HgG51NMH18Hf44vlUOR8rlg/Crhnmt6a+JecT0qLhmI
	 A/WA7kwSSNT9A==
Message-ID: <sashiko-outbox-278624@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 00/83] pipe: don't sleep with the pipe locked
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, virtualization@lists.linux.dev, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 20:13:48 +0000

Sashiko has finished reviewing this 83-patch series:

- Patches 3, 7, 11, 12, 15-27, 31, 34, 35, 37, 39-44, 47-50, 53-56, 66,
  68, 69, and 71: no issues found.
- Patch 1 ("net/smc: don't look at the buffers of a connection t..."): 1
  potential issue (1 High)
- Patch 2 ("net/smc: don't reuse a receive buffer that a pipe st..."): 2
  potential issues (2 High)
- Patch 4 ("net/smc: account for the first chunk if the second f..."): 1
  potential issue (1 Medium)
- Patch 5 ("net/smc: handle spliced data that is released out of..."): 2
  potential issues (1 High, 1 Medium)
- Patch 6 ("pipe: annotate racy checks"): 1 potential issue (1 Low)
- Patch 8 ("pipe: add pipe_is_{empty,full}_lockless()"): 1 potential
  issue (1 Low)
- Patch 9 ("virtio_console: don't wait for the host with the pip..."): 4
  potential issues (1 High, 1 Medium, 2 Low)
- Patch 10 ("net/smc: don't take the socket lock when a pipe buff..."):
  5 potential issues (4 Medium, 1 Low)
- Patch 13 ("pipe: don't request a full page when less is left to..."):
  1 potential issue (1 Low)
- Patch 14 ("pipe: top up the page pool when a write has waited f..."):
  1 potential issue (1 Medium)
- Patch 28 ("pipe: let a splice reserve slots in a pipe"): 3 potential
  issues (1 Medium, 2 Low)
- Patch 29 ("pipe: tell tasks that ran out of space when a reserv..."):
  4 potential issues (2 Medium, 2 Low)
- Patch 30 ("pipe: leave a slot for each task that waits for space"): 1
  potential issue (1 Medium)
- Patch 32 ("splice: don't fault with the pipe locked in vmsplice..."):
  1 potential issue (1 Low)
- Patch 33 ("splice: read into the private pipe when filling a pi..."):
  3 potential issues (2 High, 1 Medium)
- Patch 36 ("pipe: let a consumer claim the buffers at the tail"): 4
  potential issues (2 Medium, 2 Low)
- Patch 38 ("splice: don't hold the pipe lock across ->write_iter()"): 1
  potential issue (1 Low)
- Patch 45 ("pipe: don't take page faults with the pipe locked wh..."):
  2 potential issues (2 Medium)
- Patch 46 ("splice: don't fault with the pipe locked in vmsplice..."):
  2 potential issues (1 Medium, 1 Low)
- Patch 51 ("pipe: don't take page faults with the pipe locked wh..."):
  1 potential issue (1 Medium)
- Patch 52 ("pipe: don't sleep for pages with the pipe locked whe..."):
  2 potential issues (2 Medium)
- Patch 57 ("pipe: allocate the ring of F_SETPIPE_SZ without the..."): 1
  potential issue (1 Medium)
- Patch 58 ("pipe: serialize pipe_fasync() with the inode lock"): 1
  potential issue (1 Medium)
- Patch 59 ("splice: don't grow iter_file_splice_write()'s vector"): 4
  potential issues (3 Medium, 1 Low)
- Patch 60 ("fuse: allocate the buffers of a splice without the p..."):
  2 potential issues (1 Medium, 1 Low)
- Patch 61 ("virtio_console: allocate before the pipe is locked i..."):
  2 potential issues (1 High, 1 Medium)
- Patch 62 ("watch_queue: allocate before locking the pipe in wat..."):
  3 potential issues (1 Medium, 2 Low)
- Patch 63 ("pipe: don't allow ->release() to sleep"): 1 potential issue
  (1 Medium)
- Patch 64 ("pipe: bound what is copied under one lock hold"): 2
  potential issues (2 Medium)
- Patch 65 ("pipe: bound how many buffers one lock hold walks"): 3
  potential issues (3 Medium)
- Patch 67 ("pipe: turn the pipe lock into a spinlock"): 7 potential
  issues (7 Medium)
- Patch 70 ("pipe: skip the copy with the pipe locked if it keeps..."):
  2 potential issues (1 Medium, 1 Low)
- Patch 72 ("Documentation: document how pipes are locked"): 4 potential
  issues (2 Medium, 2 Low)
- Patch 73 ("selftests/splice: test splice() from a socket into a..."):
  8 potential issues (1 Medium, 7 Low)
- Patch 74 ("selftests/splice: test splice() from a file into a pipe"):
  12 potential issues (1 Medium, 11 Low)
- Patch 75 ("selftests/splice: test splice() out of a pipe, tee()..."):
  5 potential issues (1 Medium, 4 Low)
- Patch 76 ("selftests/pipe: test using a pipe while a splice() w..."):
  10 potential issues (5 Medium, 5 Low)
- Patch 77 ("selftests/pipe: test page faults on the memory used..."): 9
  potential issues (4 Medium, 5 Low)
- Patch 78 ("selftests/pipe: test data integrity with concurrent..."): 9
  potential issues (1 Medium, 8 Low)
- Patch 79 ("selftests/pipe: test with a FUSE server that doesn't..."):
  12 potential issues (2 Medium, 10 Low)
- Patch 80 ("selftests/pipe: test the limits on the pipes of a user"): 8
  potential issues (3 Medium, 5 Low)
- Patch 81 ("selftests/pipe: test the bounds of a lock hold"): 6
  potential issues (1 Medium, 5 Low)
- Patch 82 ("selftests/pipe: test splicing big replies into /dev/..."):
  3 potential issues (3 Low)
- Patch 83 ("selftests/pipe: test a write() whose page allocation..."):
  7 potential issues (3 Medium, 4 Low)

Detailed reviews have been sent as separate replies to patches 1, 2,
4-6, 8-10, 13, 14, 28-30, 32, 33, 36, 38, 45, 46, 51, 52, 57-65, 67, 70,
and 72-83.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org

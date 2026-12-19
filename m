Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685709;
	b=xYecyn055mYe06xzX1FbWcpuEFMBlaWy+Hp1S97h1QVSNApen81vPFYAFF0GhZ6nuVMp
	 /qFO5/P2Gh1YyoT4P4yqlPkW3aCofa6Z2YdZF5h9GFSVcgDkl7fvmr1UUs2T3iKgdNXmg
	 M3NuzPa3Ml3t8nYi/75pUZThTojKQdKgYWyNRW/ETsMgstnu4atj7n/8rvLul4BukAoaB
	 Z2rQz5KcjTRcjYnUf6K7pltjPwqGRBfVVrK6pHIMf/krjmFvOyld54bm4SK40uM2I+hgc
	 Yt2GNbCmsIJbKC4z82s1N0wEba6HOyJKEu//3enNoQUtKpPiqU4OOHcITd7TAtET/Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685709;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=ROkZdx4TPim+m0SaDekxTUVfdJaFSD7c02ogDI+poKk=;
	b=QSY0m1yqKUsNf8DMj8SOb65qN0POUWAwg8CWCqT3mAeDOFSZjkpXQ+bDg7WEnoIe1yFb
	 WyfF4d9VwNWbJfWtP/TriReLtVLkRRsRGKpZmQn7/sLgfl1facLqbWXGBhFDhkvKubw4W
	 G/AZM0gTauk/NHGiT3l4NeOGTlULqrf7Z/cHlqlDEOKjnUEERMj9oGuSSGEFtvxL4aQQU
	 wuJ7tsKmcWWvXcDLAP7p3j8HnnHxdPeEtrgdqQnuhB/rOjtmtyamEiJ5uH36TF/v/cl6p
	 JqJ/TI6IUXCNkRti3S6cGrAvktTRa0/oeg6qK8hVtIZ0W5YoJGLz7JOiacRiI+mH1DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1awbMKR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC53606A32F;
	Sat, 19 Dec 2026 13:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1awbMKR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D0AC1F000D9;
	Sat, 19 Dec 2026 13:08:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685709;
	bh=ROkZdx4TPim+m0SaDekxTUVfdJaFSD7c02ogDI+poKk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l1awbMKR3IShQIPXfEOCXKEkXmLFGz/suz0n2J/UhpuYZmP/gvErm6e5PZnf4Q1La
	 Dq/izpp1SvYl06iRvOeSOLpphX3zuiQ7E1Cw0KNGxmHI3ULWFcTypy62Zd4tSooJup
	 BjA4YSzddOEbr+O3JsCIUtbuwj4OTF8F+2vKupKWMio5IuIVpH/+WmD8jvDGr3KGYx
	 SuXSwyhnuTm9Hbi9whXiy2fUCOgPpqGL+nuE9R17rUgDssjJEOw8YQje5CwG97SmK8
	 Rc4oy41+z7RmDlQhsGwN3WOwchNb+y6w1JeeIGMgAReJkIRjPzlYc2SKO02VvL46ev
	 Nlkb5+cgvVnMQ==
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
Subject: Re: [PATCH RFC 52/83] pipe: don't sleep for pages with the pipe locked when writing
Date: Sat, 19 Dec 2026 14:08:19 +0100
Message-ID: <20261219-leitung-braten-pendant-50ec399ea3b1@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278584@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-52-363587629cf2@kernel.org> <sashiko-outbox-278584@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=627; i=brauner@kernel.org; h=from:subject:message-id; bh=ROkZdx4TPim+m0SaDekxTUVfdJaFSD7c02ogDI+poKk=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoHEcffDFLVsrkG6WYEIUyOd1kFIahnqbt5kq HqTgPTGKmWJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaBxAAKCRCOsFbVPuyx LVE3D/9P9YGYyHfk/UaBETMpXhVYEkvbu+lEJXewABSUAkDuZ7DRuwpdLwcchZtyB4Ofnfrkx1B gjin8gPpivMapj2PrgnNAEt/hXjcv9fTfKZUf2+jhIJWwdQXSyXY4dqgJeiSiAV60BCac72a/MD ir4YhzuFU5qG7BbZDHbMi5V1QAEGqAni87poBM3Wl0yuFfCHcqeheASFuJliir6zLlXqyUXTOyp M9vHCbgUvhQCbBI8C8BEv2RLCUthxYlzgCx78TjQiArk3tDz8eOkfKIqvuOlWYCn1Y7p20wNuGB 85dFd9LY43mbXwZmOHtDbIBeLmWhkAIgFqrLhKqJ4z+bAmcqSoWbf5wb5xUmK67SWgU1akbSYLD oMnVTFc7hsMFAeW5ErYV73v7BTS8EQ/cFEr11OdCF1/ordpJghNAiBomb/rEHfI2fdQMM2wgSbm wOJql39qrZrXvyFZw68+T427ZQznc+ylTKvpn2hQcdyJ3WZUX41d7IcDehKeu3fNMrVJehEF458 KDswdDdC58JS1j+yWxYOzzzgb4bH6NI4ESzoFKOWFrTC8l3k0IJvBQBiuMxDzKm/R/19GkiEK2T 3FqdVoo0wYrOmIBjyI+Si8BthL22EGkqqJ3dsS9HRdOp7dk14lXmYJFZiSt8FxjTKDGf0GxvRm9 C+QG4XRDhX8
 sjnA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 07:52:57PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can clearing __GFP_DIRECT_RECLAIM here let a single large write() or
> writev() overrun a cgroup's memory.high until syscall exit?

Intentional. memory.high is enforced when the write returns to userspace
and memory.max still holds.

> [Severity: Medium]
> Can jumping to undo here cause repeated double copies and page churn for
> writes larger than PIPE_PREALLOC_MAX (8) pages under a tight memory.max?

Yes, and then the write does direct reclaim without the pipe lock.
Copying the batch again doesn't matter then.

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797684789;
	b=nb9znKRHZjhtF+hhNSaBExmcVKUDEf1oduomWGWOfq2HW+W2MBLAnRtkSS9J4wBXR7of
	 xENh2y6bow8YPREghgnn+SpfvCbZnZp/CYaXHt3SuM4EGX8AjsLlKuIlfGvjQYowawlJU
	 4EbH6QZ2aaW3/+cGm2cmmm6aVVFil3RVTJjujwPEQi2WeWyIQcVYuplpGkspX1h4ztmk8
	 bgBGbqLINk8OkclHtwC8jFhwOa934DIRKys+N4RmgPMEM/JwDK/NAfzD+27JCitx2da4S
	 bTbBbPQ70z3+6QHR2y4V+d6U1xQGIJItc+3g9SVk1dRX2B1T49dF7PRxl1BmoW4RnRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797684789;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=WYb9UrxaSeKuBkvj6LmKZnbflMdl1qMCZ2pfvSXvlSQ=;
	b=EOj+9MEb5o7f47khE8qZR1EXec6XUjYgkcmFgZ8mmujBWv0FLSUqQsP7zFfW4O3Wh/k6
	 C2LZjJwlPkcT0T4SX9wDJo5Pr4VGiPWihGcDkMEA3tyo8LvcfxZUbkRpYTIAivfcuF31i
	 0XV8S6/Jlr7Bq0LWFxALxgEJTTStvL38EdpGgxNrjwiDNjg78tdrecLHo2itbdqpWN0lK
	 sKG5UN2F5cyIo4V9zNifG2nWkEWZ1EO0nu91u/wv9Hc9erJwVJl94wz4+/F+eO2O52Es6
	 6TL/oci4oIydbSpgZqGY+GwvwPv5qkhD7v0gdWr+M3607lay7e6m0hGo0uyrnim+i1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VS0txXep;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B47B7606A32F;
	Sat, 19 Dec 2026 12:53:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VS0txXep
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B48F1F000D9;
	Sat, 19 Dec 2026 12:53:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797684789;
	bh=WYb9UrxaSeKuBkvj6LmKZnbflMdl1qMCZ2pfvSXvlSQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VS0txXeprIRBQE8xexREjC/PiM0Z0NZSYFEaOOCJ1h5kV6mEyY0uvV00+STgiRNsf
	 2CfeAUH8nf39KzepmiU+vhdxOQ3gqSZJfzfYJI4MTSolB9bfDIkPbc4emjDluuuKgJ
	 S5tGcsOB19mNcwWgUjszb/HP24QC17arP5hslfkMyCbPxQSoqK6JAzKuUZnrcva2J1
	 JD+lKCnkP7QsdezswGzwqCakLUfiF5KPoJY84ip/65o/r6Mc7VX9Rlmp9Lyume6to3
	 2CUXioh/g8hDEBVwvsRgEmuW9vy5/Foo9VOcCuugqScEsn4/l/D3ley/End/zuVLYH
	 I1GI36J46KsNQ==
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
Subject: Re: [PATCH RFC 01/83] net/smc: don't look at the buffers of a connection that was freed
Date: Sat, 19 Dec 2026 13:52:49 +0100
Message-ID: <20261219-bambus-skalpell-tauschen-e2b0bfb827f1@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278552@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-1-363587629cf2@kernel.org> <sashiko-outbox-278552@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=353; i=brauner@kernel.org; h=from:subject:message-id; bh=WYb9UrxaSeKuBkvj6LmKZnbflMdl1qMCZ2pfvSXvlSQ=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJn4rCrg7RnORpI3laAUHIFZeWZW/tT/H+D0bF zh5NTZuMGKJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayZ+KwAKCRCOsFbVPuyx LcIUEAC7aRFnNwmvEatg2JafpLGLJMraGyGhAp2DtJI7MWF4RV09Ey5r8/biHDmp6IR4SHR6z9x PNeyJMav3U1cBclVwWXs9qpdIXe7GZGAXuGIS+zasbeI/1NX/nOmdftyYGlm60d4tBnsxVmS/Se Tj9lQk4PKzdvOVWGoBYPTQRypK0rspyd4djoCoU56rsiwkGP8llwmbnuQ/J+0k0pDjUbGxUPH8i m97xnuOppxi1o/7R+Gs0dtvidnJ0Gsy/EQAN9uaVanjzsUbhYpso92M5dHxUR/PmCCbLmajqcLR +CoRDrttQArX1n5GFm8SztMy3bcyqKZWkHlcYWH7HZ/aFo3P7nMHOB7l3LINnEWlnDFK9yGmHjB hqwmmT6MhMZE1VfDA2mqF4ct0sgXeN6zrybZQmJUqH937nfLFYjBxO+47y0nr2TehjgbWWwkqvo O8GFHSPdWJF2ME1SkfhBcWHWxvRsjsi2w+RMyT12LCClt1HcGknEseZnTZVA3OBX3yZybba+eZD Jp7b1pZsc3G7NyPnMDKpCfaC951+u6EYKX3pCSV861k/1cgkLRfagLCjvzeF4mCo2d/hX5qx1Uv APqkj5D0rsIZaP7j1I8mRP3Q6aMhhYVVTLCukbR5ROH9IlkO2/mwM/s3q3FdJFSFUF9neYGacZV NQrRkc79ERI
 JarA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 07:41:22PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can calling spin_lock_bh(&sk->sk_lock.slock) inside __smc_diag_dump()
> deadlock on CONFIG_PREEMPT_RT and run softirqs under the global hash read
> lock on non-RT kernels?

The __smc_diag_dump() part isn't needed.
d7900fa51642 already covers the dump.

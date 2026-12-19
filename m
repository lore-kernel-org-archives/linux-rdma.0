Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685802;
	b=xTQ+9audArLcD7Zh03OKLJUJJo+R+kxbQtPYDqmuxsoma8hMKawfzIr8CUuG0vMskD9B
	 k084E2sAVI3PaOWODX/efOswKdaoiEk7w/dKobjxWW7OgF2kGfiBPgtqpk2sHo6G8Re1t
	 pnge/uU0g+ugAFXYQiwnRKQg+x1dCPOny9Lz44MdZCzlYusZl50rSFUObL4qXqJAs+/tn
	 +JXEBck1V/z00UkPNNwha58NwEwbHE6SD9m6CsOIIhoT7EMfBZW1VQy+tMXmV1pkNzvfQ
	 FiJjOf2GuIQflTnYkJ324BRMUbINxLtsgIONyDFLU9kAwJhN8yKWLZHGNAU92h29Jfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685802;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=4XyLrdibdNpi4FUF4ZbT0ioSGJIb0pGTK6TezDOGZ+g=;
	b=BWgtitiwl0oMhwYaK+jKvQ0EPLocbMEPsMpbqbsS+5VQrm7GLCPnTcJIc8LuxCOo01+O
	 wfK8ozc8Wxc9tsOTsnMTOat/zXlou8Be5APbLlKlBwRBgp2EgDDxpq4JtsOo/llKBmqlc
	 dEssnkfyD0KWl1yLlpeiqJslpV4RhSH+4KW+Ae6SNof67RsVZoXxYTScyXYSE4pTOHRft
	 AMtkDN3K367P08MYFQ4z0f0bpOE2S+vaQ4qwsBtur3uHhRHTjihXYxpjyJPeda5Vofpo7
	 TTLQyhQsZBEWvvjiO6bjzc06n7iahioF2BOc3l3KrNt1f8r9Mb2KoPJMOh/fUXM/Epg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gUVvS6qW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E6E1606A32F;
	Sat, 19 Dec 2026 13:10:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gUVvS6qW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A0EF1F000D9;
	Sat, 19 Dec 2026 13:09:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685801;
	bh=4XyLrdibdNpi4FUF4ZbT0ioSGJIb0pGTK6TezDOGZ+g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gUVvS6qWMTsIrw+Grk4FHGIZOQ7gQ9HPghvDVloyzEgkBqCIKCRXtVKJBQMbd7DE2
	 JSBoUJXW+VkNNTnzIzBCffhw1L/PDEcnonhiVMQ8drPUL2Tdmp+lJYZv/FcPKfEd4B
	 Dhko3LUfBVXfnKmtOLe6RplFUV1wSBtfqvOMrRKL95iWYmQtK6YUevgbp2vfo431A3
	 nFNM7/JbT05m9eZzaeyFyDP2bEezn9kOPJnJAGlDbfY4FbOL5cVvz4pUpS7QKS32ys
	 LwmLkcBa4B9oQj8pvYU+F9oO5Ye/qerZmwFOx2RVdFttvvYoP8D6s2TBJZ6mNeYlCq
	 BvyapMgqInFHQ==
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
Subject: Re: [PATCH RFC 60/83] fuse: allocate the buffers of a splice without the pipe lock
Date: Sat, 19 Dec 2026 14:09:51 +0100
Message-ID: <20261219-kinowelt-artig-zuspielen-7fc827cee26d@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278587@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-60-363587629cf2@kernel.org> <sashiko-outbox-278587@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=511; i=brauner@kernel.org; h=from:subject:message-id; bh=4XyLrdibdNpi4FUF4ZbT0ioSGJIb0pGTK6TezDOGZ+g=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoIgCPeZnxc8+f02yk6dUi0FeSOpPiEowCepc ursIHYTygKJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaCIAAKCRCOsFbVPuyx LVG3D/9NhYj1tzNG8pMOHUeBthnll5UN/HcVC5qdFHWFXaH61QjxzVzzLMos8UrwHWaTKMf84w1 sh6jDA47aX51amrM6WAeiW2av4xAbmEsnHpTzLcWpN2ClLxpymOZROhAZmeFQD2Vfyo6Zrba+EM 51tCBg01Sizgm+MBlRV3QRyuDtq8EB6qXYPzCdFK3SxV3kaZ9GWPWJJLk5ZtfTa5LcOe/KXIp3k RtR7cKNgrxVXEU9F3RnVUUb+NySB2D12ydg3v6O2gDI6h7hRsO+9cSkd7nMD0hbz4g19rrQEZRL KM57zdvAaR2gljPkeHbYsJ9B6jAIRVApFN+FO2XhW2x/7BG1d6fnLDCSN17/9kn2fo2LHqRVCHZ M+yEG5bR1k0/8F/6jITjHLFEYVUC/oOP9WQu+FH/cLmxg8Zrnh2elqjENapJcnwHtYl3pY0ud4m rB77X4L3fIqmDAyLmvplYpu5zd9R4WUsps6NgREEm0smcHi9ydBD157Vv1PM8NBiuHF+S1aHT+H I3SGFbtnv6OkJFwdsEAl+uD+qz8Me8HhdIgq2CdAEbmoED1ugiG2t0zmB1mM5gurEEem+Cn5Rfc lh8dt4etx9dnMGZQrY0PPI7Cy0m/2Cjsfx6kUzPOjpgacT1FDIgn/TVt2nz2B4oB5zLKjqnQeZy AWn3GvSIAPQ
 ZLMg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 07:54:45PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Does allocating bufs before pipe_wait_unclaimed() waste allocations on
> contended non-blocking splices?

Only if another thread uses the same pipe at the same time. I don't
think that's worth caring about.

> [Severity: Medium]
> Can linear growth of count here cause excessive lock bouncing and
> allocator churn under concurrent writers?

That's the server's own reply pipe. So it can only hurt itself.

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685972;
	b=Y6lOJnRRjM2jR/E3174DYGzLuFVbufYeM2Qdx0iLMB4AdE3jOrKjgAuyN2ML1h22P2qq
	 UdPoQTK/sfVytt5rMEeN8CT7neaVjS/DUHoxa04GV1DcZj4giw3JW9WaRbHpGIdFzze9V
	 4lYK2amKVF7ig+t4WmFCMk+yGZBE6RnnHqEB4cXj+I38fWQhAaLLjruM+9sj8OKgJe4zL
	 2PwIYulngyC62xhn4huVk8nXEkcdY0taFb4diu9Utr5pxBN2dc1g4FPL/NfQ6ZFQywp7b
	 J+8sil2HccJgNO8dIdpNLsydAjWBFkxEBAgZkQY8mRp3+Au5lMtoFbSBNYY0u9SdXRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685972;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=+epeo1xFY8YX4hdSAQvOP6nidIvMwTppBP4Ir5+Mf68=;
	b=ibi3K9+/YzGA/XLrrOe+3KJps63W41Zn0ZHAdxx+l6lEsbx9RokmH6cI4EZA65Fgu79r
	 SvY5zJ3MmdoIM0FZyR22VqYHOxNpzGFBSUl2FG8wjpR4UZXsmo6BN5pSVVLyuSlefnyOG
	 dAisiSeq8o27BhlZRIPIli2zy3jbvEIFsJKJhV5RfEsFJsiqdFtgWq3iBp8zutIr63BRY
	 uMPlXLKYtZB3TH3IeWCP7EojPszPVxLaDG3DkyiLfidwrH81ZQaoHc6vptpsms7ttvHLd
	 Hc86RNeKMgrgAnOE3oh+xnyUlDIXvrs3WIDds61bve6Pd/F9cj4Jd10CIBg4sB3esfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XL32JVcY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B0C0606A32F;
	Sat, 19 Dec 2026 13:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XL32JVcY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE4161F000D9;
	Sat, 19 Dec 2026 13:12:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685972;
	bh=+epeo1xFY8YX4hdSAQvOP6nidIvMwTppBP4Ir5+Mf68=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XL32JVcYcdW7mysTo+GXKGSo7OdfYl4fp3xROTib9YdlQVMo/bv8Ctc5Z7ADT3blC
	 PjXU0NUmXJPzEG5prSPWJ/X5nnOa28ugzkm5nWjD0YPOAvuUdca69vzWfKYH97YIF7
	 /wSIVQiFs62DXK+EzweOLQBhCR8mxWNysa7zvEhAdt3YcGqxhUaRNxcB5dYffhk5sC
	 hwlB/sH/MO7lcQaXB3WfkZ9jlLS2DRK0zvyAwJhSvx73izgk0At714w2YlxQfO3py8
	 30ffq5ELcWFWgtOCUCAN13T5KCVtQEoQnRfSbKRs2BnGvSO8Fgamjx19t0ILX7xC5d
	 sHyfh8okAAKHw==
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
Subject: Re: [PATCH RFC 70/83] pipe: skip the copy with the pipe locked if it keeps failing
Date: Sat, 19 Dec 2026 14:12:42 +0100
Message-ID: <20261219-bauzeit-frisch-amtieren-b78fd0ee6ef8@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278610@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-70-363587629cf2@kernel.org> <sashiko-outbox-278610@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=428; i=brauner@kernel.org; h=from:subject:message-id; bh=+epeo1xFY8YX4hdSAQvOP6nidIvMwTppBP4Ir5+Mf68=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoLLLaG7mdvo36efJ5TPimQa1vN6wfdzSztNv uN2/NuyOqeJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaCywAKCRCOsFbVPuyx LR/BEACBFEoD1SyXNRAy4oQNwq6ZQ3xcLu4oMl8hMCL31kqSWjeXZkgZpZcmpGQmO4/xzjdVZyR 1Ht8HOZfgcQThEz2GU+rcSyUkGIyeSGXd0ryvIRnWVtnYnBCxo1BhHGwURpQxizMX+dvSPAMxA6 OkXdAjjMoGKfem1mK9xlA5aVLsVV7w3VNEaHSYlzFTvulN8Oa+OOsBJyXlsgmlVpxCX3oi1biQr 6OP2XxYYmL/Xr+gTAbgH6kfmWB1gR9MLyKkwjS5IL67AtFiIz0QMLx5oxx7HgtMFuzhJT45MHsd bZ/QDpxEKKRWAq8mckl6At/SK44L1tmY0TrAQSxJLeVcfuYIVrDLU6p/13tU8L9YNsXkUuhQiSX cGdnUSFkd64v+ELVTxMJCEbESii6l71KQhSZMPUIp438WWJf97TVxLbTlzDbst382G6lmLJhJJw Wfo9UnCyiVuWE+hLwq0Jwbvvy1iReoSjBUTHGXZEvgngvdMSkU/WMEWTPQxawpiF7Kv/gaD7JWF E5MkO/yCWLevRuCUVtxAipmlGIbgKjVFMrRhyK5Lv3iaJX3+ShRQBNtHJFVSfiqLrfCdeWnMyG+ Q2WrPNNd0OXnPYGqkDEslxEt1iaSvx4zHerdPUKYQ10/HbhiZvAz0NNyntpV9aHwxv7YBkPOHgN qixpc//YoFj
 I/JQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 08:04:56PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can pipe_copy_hit() leave miss->skip non-zero after zeroing miss->streak?

Yes, I'll clear skip there too.

> [Severity: Low]
> Should pipe_write_try_locked() decrement write_miss.skip on writes larger
> than PIPE_HOLD_BYTES?

Such a write doesn't copy with the pipe locked either. So it's one of
the calls that skip it.

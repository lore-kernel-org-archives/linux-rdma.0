Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685843;
	b=rZ0ls3DnKcUHhiTyLtnQAVDi7o7H7pgfv1fkCZG0I9IqBqrHWV/56tUtUtNJyzdP9dgQ
	 GbNMK8YFF/tJm3iZDJy2UgCRFR8Clqen6GzbuwgEHuXNyG+5cs5nq/GezUDcb8KA8iicD
	 E1f8S06YQvOioZJXVL9WqosO0+tPwugy+cGR/ULwJAK2UhRgulcYxVXwzAmsf4/sO/wSN
	 YdtimabyzMYo8gnVHCs6i5Wtg6pH29ulBqBGJ/PkUj+1sl04iza0mq7YS4qPzANI/okto
	 yfWXube0dbDN9F9uc7A7e6WhAlwYxn8YuO7Nh6g9Rrs35gWAJqY/iDtaTURkPoDj9CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685843;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=sPjnOhS7dDBmBQUm23KVTzJs9K1lcSp0ELdjIRZVY+0=;
	b=eEtnOrIWZ8fapPbz7surmO5vuBSERtotC1RLNE1ADTXmbaphEgonMWccN7/dnj55Ggnl
	 m88pRRc4eFAnVLL2evMC+63Lmm2BoYb1i4vjrMy6ib/NUM4LvnGKLnMNqlsx6w0HFRIkY
	 bc+aL1SOsxw0pUDKeY4gFSAPyjVb55+Jad+YqK8+FrDEW8teIGtN+e+Bl+inYxY8/tf2w
	 dr4OZo7wrbkGXuVOo5MCb9nhVXVCm/kE0wnFZDNqXI1PuWEHp/yo0w9gWEbo7CacU9Yv3
	 mfs/8/JZINuPcilHV60XONtVHX6/m6TvRbiraoHlfzwR4GLapOD3QgRzTeYHDsyPIyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gH2hASCL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95FC5606A332;
	Sat, 19 Dec 2026 13:10:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gH2hASCL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6AF61F000D9;
	Sat, 19 Dec 2026 13:10:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685843;
	bh=sPjnOhS7dDBmBQUm23KVTzJs9K1lcSp0ELdjIRZVY+0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gH2hASCLQIy5Rkep8JI25VG1YKFk/vq3nvqX62+vTtTO/6STBblGu3h5Q+W51qZhf
	 kVOJQN+X9MVzOp/oHOUWbyzzdCGpGDUV2IA8MFR+7PD5UyX8awEo2nm2gOBg7THliF
	 miy4AEOkVa97dlKRYXBNhl/6TMki6Gda0d+RFU56IZb0pmjMwwTOHkQEqhcVDHElkp
	 10y8lzD4DLPY1gaolIuDUHNZ2QIrokyimQ7alWLxHKFMxBC/oM7lr4i4k9SyHuFKIt
	 JZ0oCH51pfcptz8005hCRnEb7s9IRh6Yfp3YA0q8aDGHUAafszZZa24yXVsE8fWxJ1
	 v2Rx5M/GA/2Rw==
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
Subject: Re: [PATCH RFC 62/83] watch_queue: allocate before locking the pipe in watch_queue_set_size()
Date: Sat, 19 Dec 2026 14:10:33 +0100
Message-ID: <20261219-schichten-geteilt-sandalen-6e071ec6c474@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278589@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-62-363587629cf2@kernel.org> <sashiko-outbox-278589@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=799; i=brauner@kernel.org; h=from:subject:message-id; bh=sPjnOhS7dDBmBQUm23KVTzJs9K1lcSp0ELdjIRZVY+0=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoJK6T0vTvLt3C+1RIgEdQu4yXWA2c+z5tW2e 1+F/JL+4JGJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaCSgAKCRCOsFbVPuyx LeOrD/9kC59NdEMX/EhLJf6+cVQYsEg5zX2Ps+NND1owuMfgzTmzk4gW71XkzZ+UVK2NtWuUrnl u8vUo2cdg1R1ihVoAjCWf8GkV1ZQ0bCioDAJ7jgQx2HRLf1dlb2q1AJnMn7JThkVEKmMZ0Jp91l H1X7/tV4x3WM5rw/bOVnfCTA3leWsy9M+Em3OV3EIZCGy5A0fONqrX+nIht/z8+0lDWxHSxu2gG R568lYuVLGfcTX4ANqLB96DTBemu8O8JKJGQGm5Kj5HujG1OpmjRV0XNGCNdl17sBKFTPMiH95r 5RVS4CWwdMyHgywue25tyQ8XL/oLxMzHkijiomR5bCgfjfIwzztwQYJcrDqyO8neiAmCzqUanPJ 1gwXomKeYiYKrh2EkD3X6Ds/ni+i+irsNact4bumZsdOzIUH7pZykm0rA+nsGqbZBIBj0T6mhIl 1XXRUs7vAm4bui4wwq/m6Ohki/VkXOs3M3qGA+2tflGZlDgizuID7sKS0i68MpdggDOYrGaLYVZ ghv6/dh4/3cXfeWDSfsMvFWSpB86nZwxbv8UXYVjKB+7XxOG7giU0NzflpOGUPQ201Q4mdecf31 RnKlTdUqBsDJ9lxi7+5BYTYS3l3tkMoj3PyYtQnEwYjiZp0KVhKC03e2yPTHn/9xT1oYJxGEioz tP76dLh+pvQ
 w0Ug==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 07:55:07PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Should the later allocations be skipped if pipe_alloc_ring() or
> bitmap_alloc() fails?

That only matters if an allocation already failed. Not worth the extra
checks.

> [Severity: Medium]
> Can an unprivileged caller transiently bypass pipe_user_pages_soft and
> pipe_user_pages_hard by issuing IOC_WATCH_QUEUE_SET_SIZE before
> account_pipe_buffers() runs?

No. The limits are about what a user keeps in pipes and everything that
isn't installed is freed before the ioctl returns.

> [Severity: Low]
> Should this store use WRITE_ONCE(wqueue->notes, pages) to pair with the
> lockless READ_ONCE(wqueue->notes) at the top of watch_queue_set_size()?

Yes, I'll make it a WRITE_ONCE().

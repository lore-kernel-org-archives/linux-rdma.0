Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686051;
	b=dVj874CHlhSXPW5NJpimDzuyatNOKSiiYsxjw/fiWi4iBSpie97d6x57CGe+NweMSelj
	 pQDvJoMitI5MuRx7nvcTx9x+4IlVWNGL+CbHIbjm8Exw3J5oQLYaJU8/LSuhVE9tvmgwT
	 4ryHUWGAQkLBeC1lJoZOdOlcTiGRVqB+SCGvQtElCnEk7o75ZrQntiRkLXE/s1XI22fcB
	 hCbW/5RlaZ7eJqe5Ux1J7JbIfiUrNHti5ZrH0Xl3B1iYUJ0spjDhKjYa2vjy32BG0b6gW
	 sDVW+i+MSyf+zV6OcC+6fwyTscnMrZA60HA9CFr3kxfCNfCklZHDj7WPrELanVXnUkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686051;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=kUOQ28i28zPK5NAhu6+dZn5sY0WVUaTjYVWDsjIwIHc=;
	b=euao0FSy4SUTmjaR4l640m5wmN7WeoP8m10YSQ3ZtpTVtVGmJGOM9xensQgOR6iHhgi7
	 SWO6A6dufyUKN0orU5V3m9NA9TtyQrfGQomQWnjxKRpOwnPIPzjCAvaz5XFf4zuvHpU2j
	 eIHHCkAtsZbxWUptzV7jfZt/o0l1oNIwn8XNmqfLqO10NqUMS5CyZUmRI9DY3goNuABEB
	 OPpklwRIQNFuOII0sO+f6R/kS15DcEbNDYtdeP+kn6q2wiZotGHRayf9IAJyo6lyl2nas
	 na4lS/YSL9gySE0e8aHOpUalOxoU4yzAUV/HGNzFRxHcupW0SkS355vB90rh4jSDl+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDv80fZ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FAB9606A32F;
	Sat, 19 Dec 2026 13:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDv80fZ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A25F1F000D9;
	Sat, 19 Dec 2026 13:14:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797686050;
	bh=kUOQ28i28zPK5NAhu6+dZn5sY0WVUaTjYVWDsjIwIHc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZDv80fZ5USaekXTJXl3naQ7WbOEgmeNQImH6N63nZXdZb5ADwdeG8oT9VrSIoGjBb
	 tRevzBq8FrDg4eP1Fe+8okJdm4ZUOWwkflJZepLblfzzi5Oorlek+xkVeNsvM0lrHp
	 sL+ZyIjCCRKVTskJaIKEdIrDe01yVPa8s2P63gS0EqGfpOQQJ9Ucz+N4viyzRLO8lV
	 0zZr/BCpdyd1nd3KXumoH++lelod9BPSzGzL7fa9gFqeB57lrxMDmBGeHTJ6NcswAn
	 MwGDs2QT/uau1K1qcK6ZCBPjF8nlni83gAb4+uqHqi+Hk49yNL74AxH0d+EJrqT+F7
	 jtO/qAEcn9zzQ==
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
Subject: Re: [PATCH RFC 74/83] selftests/splice: test splice() from a file into a pipe
Date: Sat, 19 Dec 2026 14:14:00 +0100
Message-ID: <20261219-bankverbindung-zutrauen-stirn-7d9f9eb2dadb@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278607@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-74-363587629cf2@kernel.org> <sashiko-outbox-278607@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1761; i=brauner@kernel.org; h=from:subject:message-id; bh=Lswf7LiDPNCSuZMnucdim0F/iqlV6NwCZ6TTXJWghlk=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoMZBr/py1MKutAcsyeKXAtLEOIUPuSeB/azF s18XIMYf/KJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaDGQAKCRCOsFbVPuyx LQ1eD/41dhW1br9+9wL/pMPpsec0v08X4pd17yUekMZoQ4wxTh5KNzWl4P9Skfy0q9ASz9JhR/E oVBGSfKZQQ9lsS1P+mMh/pbQ5mkTQG7tJFJw5sfNQT5m3SMW34bTk7JF4wF4n2xpkxWLobMO3n1 cfG3t8vM1L1eNKnGqfMhWYRIo24cmgIc3nP5Ke/GXM2WRtCtNnENh6qIvUyxN4sZQ/2tmGFz8VS xkHUDF8ux9CtEJ8vvjB0Q0KSwVKmNHp151CY18/QZ5ApV1mP6rztWSh7SFcUMj9t8mvXGE1H+HA yVE75qrUsS2115VtXfLpB4GMERPL2TI6l5HybcVJs0znCiGy2HWGXYS3W78EtpX1Em3YYINEaDk 1CziFX06j1mI4w3qTM8HdFoTRtKrz55aVPeTA0uhoFzMr2jAo0qnUS68PVSElvIuxaXe7l8qBZu 32J81DXLbd8xeRaTnHAH62Mkh7CiFeQArq11uvFsN+WAjJr+lng7F1d80XOcSAQkfqGz3BizHCl hlWyNgZozkwoNapc3a0yhUd/S5oaLYGDB1uPQhlt6YgqIjG1j3qlVV3sgjPeUjq3hFMHo1Afj+i RguiPyblsUGcJzbiQfEpNKAucHnDrrO2BALBWEzHoYUZIXG48424vWnUC+5TkObHmzZ/vWxmcx9 XpuSeEEOzP
 7nJxw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 08:02:44PM +0000, sashiko-bot@kernel.org wrote:
> - [Medium] selftests/splice: predictable /tmp paths allow symlink
>   clobbering as root

This is a selftest, not the actual code. It doesn't have to defend
against obvious abuse.

> - [Low] selftests/splice: missing -lutil in Makefile for openpty() in
>   splice_file

Will fix. The pipe selftests need it too.

> - [Low] selftests/splice: missing SKIP for optional PTY, inotify, and
>   pipe resize

UNIX98_PTYS is in the config and INOTIFY_USER defaults to y.

No for no_memory. It only gets to the resize after writing to debugfs
which takes root. And root can go past pipe-max-size.

> - [Low] selftests/splice: fixed 4 MiB FILE_SIZE breaks on 256 KiB page
>   kernels

Will fix.

> - [Low] selftests/splice: open-coded O_NONBLOCK fcntl instead of
>   set_nonblock()
> - [Low] selftests/splice: unaligned char buffer cast to struct
>   inotify_event *
> - [Low] selftests/splice: blocking FIFO O_WRONLY open before checking rd
>   in fsnotify

Meh, none of these are worth the churn.

> - [Low] selftests/splice: leak global failslab ignore-gfp-wait on ASSERT
>   in no_memory
> - [Low] selftests/splice: leak /tmp FIFO file on ASSERT failure in
>   fsnotify
> - [Low] selftests/splice: leak /tmp backing file when FIXTURE_SETUP()
>   fails
> - [Low] selftests/splice: one-shot setitimer() race hangs tty_signal()

Will fix. The signal tests in the other two files have the same timer
problem.

> - [Low] selftests/splice: leak and race on global failslab knob in
>   no_memory()

The leak is the same as above. The race needs two fault injection tests
running at the same time. It's a selftest and the callers just don't do
that.

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685402;
	b=wGCHxchzMLa7ZrunFn5N/DlMITbtJstReOC6cEi8uhH0bUo8N/pxmFsXeXxv9QUqRxIC
	 R4Xf5eoYG2cEkaR+3xHvGGwAOzdcfrOkuWCH7GKKUJzZ/HqTPVf+CwGJD3neFEEXsiK6M
	 vrqSlviYFLHrOx/4QAwdy0reSfd8kvbsMu5A+If2mC8vOEd6meOUlPr+cyTfLOT/f0Ixp
	 6zdQ7VxkdNqydPQsa7zZhjgJ7Rd4ZC9xLoh2eIupdZ4ilNGifwLNCYfl99ZDalIJllbmm
	 0o7mMKpjr967ifa/m6EtYLWH2PL2k7u//vdILjOTGJpddgTZntyySM1a1ti2Fxo+QqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685402;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=AYmCveKdgxrghLkj1oQarvXyno13qih4ay8F/v+qjW8=;
	b=UWZDmwLC3oS8UUfrfowg9pG/Bafd6uK27fxdOw/5yKE5bZhGaysEuOwoh6XoO1VTZ38z
	 Ua/llrP34/Gh927BecNYMf/38kTgU5Bfon0Q82txfPsGaw7MNSCC1GL/Q1cs2Ldu6rNYS
	 YDb+kcdv+BCVYN7M7fTCBznnA2E7E+bzsAO9TsIqHMVUkCULHT8jdC/uyYXmeiGv0avQS
	 BnjP1OAVSSN5OPzbOmWyfM69NSOBLSAlEsJruAghvfUPvTrQvQFUJRQNuGwLZau1kf/P7
	 pVXcZtlEXpW29lOZx/3IEKQ+cSZ4OePS3gL7FEG+JMnbhQp6PrIVt45he7FqGTP2ibA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8ITejOd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4983A606A32F;
	Sat, 19 Dec 2026 13:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8ITejOd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6FFC1F000D9;
	Sat, 19 Dec 2026 13:03:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685402;
	bh=AYmCveKdgxrghLkj1oQarvXyno13qih4ay8F/v+qjW8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j8ITejOdMMD+W1cTY0EHczjMmaOURgaQycjy0VvCa7gE4wwPlJe9JyrsI8uetOK1/
	 KGLeGGoa9JOkQorbOTCaUgoUQY6682prlo2zdUj0PZWjFHPeI4IJjql22/mcM3cw4E
	 fa3Po+ar96p5hOxzYxWBlVCQ4WRIjs1dMIvud7yqAqkCnylDTnmnaHzUPmHXvA4E78
	 EixZxRkvxlx6DRYz7UrgJm7Ad4MozOLiRoV/uROClQQufWFMXJ9VEWAz5u255f2YsE
	 FHqswb7KIcalJN5pGolRKy4QljI4JlLA5XouJSZ/yzHDfgGciJ0PgpKFcrNThROmWK
	 87AD7acXQr5lg==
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
Subject: Re: [PATCH RFC 32/83] splice: don't fault with the pipe locked in vmsplice_to_pipe()
Date: Sat, 19 Dec 2026 14:03:12 +0100
Message-ID: <20261219-altglas-gehversuche-leidtragend-6216e015a62a@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278573@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-32-363587629cf2@kernel.org> <sashiko-outbox-278573@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=332; i=brauner@kernel.org; h=from:subject:message-id; bh=AYmCveKdgxrghLkj1oQarvXyno13qih4ay8F/v+qjW8=; b=owEBbAKT/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoCRd6mFwAH9bJEhD45F3DiqwH5eph8BsTB2p KbZ1uTEjI+JAjIEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaAkQAKCRCOsFbVPuyx LT9GD/Y7P+o+jTUilmw6NnI9iLyj8Xdb9IkwqI9VDxyrl/fSUp0P1nENnxY0MM85Fxipz9IVt4D M5t38rZZpxve7Im9Tg4/b3K5e55uw8brY/IHiozhrpr7LZvetVm5ZCwTpA0u4sC9YtRSejM9u/1 0ClmRJCgZwq5nEPXVNLEpiEID2DiiOnlvp8Bmc/tVHKZoDuSa8ZGSr+mS3oLUZu0PdFrUcuCxzl XFRywZuCvPySQrzPlhapNrLNup9XZJ8nGQWLXXeBO1vr1U4sDwdmhDoqw2f/XBxMVES66uVa4yU DbmJKyBgQsPjm+xWpn+9fniKJnO9yR854Qpl7krS/0Qos+lk0my3V60FF5RJC8NtB2uCuKuoIea RAYOEUaP4j14SgY6eWRthCh0tlpGrTu+wJ+DC0lQASOUNfd65YhJ4IQc6RvY5hykNzf0nH5zTeS yaP4RZKYT8FgxVtamL8rL3gdLy63K2vAcRHqzt4isLo2eYXLQKQsG7He6V/xOb1M2DBFmLaW/Od vhaqzwSB9NXGAyGDg3i8c37QHzPpEoMT6Y72M1/XMXPJLf9Bhanqj7cxz3O1QLRKS2CWQ+Eakol vh6oJ9lR149TtDf188UKIitV2XihFU8SNkz80Ox/PvbnLPp5K7jGJNKtXcy/mwmwaepTozzyAmd OfXdvbCqFCy
 lp
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 07:46:54PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Can a leading zero-length iovec segment force vmsplice_to_pipe() onto the
> slow path even when all pages are resident?

Yes, and it still gets the same pages into the pipe. I don't think a
leading empty iovec is worth caring about.

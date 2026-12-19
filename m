Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685821;
	b=t6JUnqUvm+VVFs58yG2GLIQDNMrjeEOdVkMI/YXxYR2A3rxs6ssE0oJaDR3aiScnkgMY
	 OaQwzsi2pdWxSPJ2NAECKSEDVhwmON1cMlJB/6FTaRgG8V4DKi5ki+BaqZAIoSafv6MHi
	 /lk9Dz/x3wNj7XuzOjneTo2n4wGvxPwj7Wv7IffpywG1hXfAK0ZmsfeinS529L5k8KPoO
	 fTBHbncAvky2rDCjyncRIw5Df8QQJ3i+eGv2v8WaBgKL9t+fIjzkl0hgOgaoAfKN2B6OK
	 qHhROINbe+nK2kYm6iRbojDAuZ/XJwmvnsaGOsWHm+1vz2Ym0JUqHEjwHtRd8zYdbRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685821;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=Vp87kNy7vVgf3ig5sW1poD0szkvTXKWLfGMBFiJwAaY=;
	b=JhZAM0Y1uq/9NcNg5EGzYvJh25BcLQhvj0BNb0OpqwsLOuHnJDEIYhOfg1ovFEA/Xyh0
	 idfiDO5ABgrmGob5DgfIHSi6YcWrh2qp1VU8ykP3KfQ/fWqYxPKB+MiXPLxmFcZDi2KoO
	 546ci0chWPRT5QCBcfe4ZJghoVX7X3Q4XvYK/2vYowYxSmlhODcJQyiMkh0gqs7W9PGyC
	 DK9Ur1zXU/eZvRo8HYKQmBzV9KmrTxEO7WaVZMqxHiS42l8DQBgpK0GCnaYm950imycZy
	 Ede1QSCCykl0eteQsVwJadB8GOWHvFBuE5tO+Bh/xaGLfqD2beHLDCJT4OseUsVmU7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLkoga65;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E40606A686;
	Sat, 19 Dec 2026 13:10:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLkoga65
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62F9F1F000DE;
	Sat, 19 Dec 2026 13:10:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685820;
	bh=Vp87kNy7vVgf3ig5sW1poD0szkvTXKWLfGMBFiJwAaY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SLkoga65G5uLz5p+JLTbrgWYoaA/DXpPaa27KliNW5qIUHZXA8fqKkGJpUpNrYzBU
	 lIJ1TnYaAELZJG/FvlceB81FB0UQkmNAkOju+F0U/Ut45b4V/zb8I6qZabXQ2vBuKX
	 NDpddcOo3Q4y65PJVI/ME41jDHpxVgYgZevoNKZvufSCdJTl4odDNLB9NMoYEdpu3a
	 NE065eA1eW85+Kn1ehK6JU6ptrzFBE+gVJPK7pB0llHUFKUsFfGw8TnqyeURHCLHH4
	 HxUo2p1jo2vq1W8JPimZJ6TTb88WnlqYcO8+8E+QRFyX9vIjgMYw3i7SxpkuFh48I2
	 YPe7VH+1kNx2w==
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
Subject: Re: [PATCH RFC 61/83] virtio_console: allocate before the pipe is locked in splice_write
Date: Sat, 19 Dec 2026 14:10:09 +0100
Message-ID: <20261219-ersetzbar-befund-mantel-9967408db4fd@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278593@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-61-363587629cf2@kernel.org> <sashiko-outbox-278593@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=542; i=brauner@kernel.org; h=from:subject:message-id; bh=Vp87kNy7vVgf3ig5sW1poD0szkvTXKWLfGMBFiJwAaY=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoIzfOWhAS3eQezuP474I0zqstAcfvCYKdWfd IGtA43ezeyJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaCMwAKCRCOsFbVPuyx LQMwD/43oOyI1ssBnKlL/+AbF2qLcl4OuqdOVAZRxz4ctdAf4vwI0Zx0lDRN9oZRKF9e26dDn8S 9tYcGKK4DorK68ua68bydAuWh0NaqqGjdWLaMJ0j7/NbPKQ1wv63B2hT0xHG5Qlaxp6n3sccx6S CTvYQnCiTAdeSwjcmodQSzk5X775c8LBkiL8dKDWf/9XQ21hhcTC9XgB7Auqepj3c20dtvHHYco oM2Sh55cNuQ1nNKDd1PNXB1BGTTg9MNB61IsGrxd0JGCSp8blBGesyhP+Uj3sQJ1YV9NYvg+u2D Rpkt6DSInKdt5XGR+Svf+2ctMO2L98Fl8KPbMO7YdITX8P3a+oOKcLP+cXUmx82l3+sbDkwMEjJ fEsIjK7eyA/rY/05yyZq4sLk8TT/v4JSzM2k/O0yw1CfQVA5PraXSodm9r5G/KiPL/h0iB/+xwL 3KXDNuzrQSAUBcLjK1yiHc/OMhVhvgtNRrqWZxjk9djhIUwHAKBzofLkfx7ySscqCih85hOXKlo g5gbxJIfphqEiYO3Sg7KAqv4WzrrBFxtFv1d8KBZxDJ11jt0WqDOQWP0HwrrhVsNdrLYniiJ5S6 AA49AW9dT3r4nZNgP7qN9bn1b0nr1mWFpcJH1EiVTTuIe7ehJK7H9KIZB77IDJyMlrklw+E5JRi fAVJ6Ryo/cf
 FW1g==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 07:55:50PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can pre-allocating occupancy pages without bounding by len cause quadratic
> allocation churn?

Right, I'll bound it by the length and cap it at 64k.

> [Severity: High]
> Does buf->sg need sg_mark_end(&buf->sg[sgl.n - 1]) before __send_to_port()?

Yes, but this is pre-existing. Since eeebf9b1fc08 ("virtio_ring: assume
sgs are always well-formed.") that happens on mainline for every splice
that takes less than what's in the pipe.

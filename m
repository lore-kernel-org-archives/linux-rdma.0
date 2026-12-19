Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685292;
	b=I5JLEqGNVSdvQ+uCWp4owVGEfZkgX83VWTnGH64B1opcWXqbC3dNu/5YUkSUkedCfU/V
	 BSHvDBhWitCKVMMG0NtIYdCEMHEfOFbo0CfCxIxlHYfF3r+snuHytaD/C+yIZ3+WExOIS
	 C9fTtM7AGjEGmb5cUaXjMdlML7DfYiMEZQyqZD0zqUFsf1ON01gBP1HOvWArN+7wRONo4
	 LEuE81vlpFwkrxAxb/AxohwWNHBAvw6g61F03Mwt1m4L9NKxIJfdmJ1mSSwCVPIoG2lOe
	 qP7Gtr3KtWjjF1i2yvZF+VRO1ZKOl8PvCmagB9i2qphAVX5L9DDIpXq+3lgkeIFNKlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685292;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=3TcHlvDId1nS1L9n76S8E1noVnmOE9DdbU05gz3dO+0=;
	b=rIAEB28LXrhkxtYwhfqgZoBxE5vAnbKTv2++ara+rNmoK+d4qe1UvdaRD/Zl79S0MAzx
	 xrl7fdiRKoZnym8KJWis8CkrEPMP2McbwQYlEYQKhFfPwGwKXwwOCakwM7PgcV8PUlDHe
	 c81vHT7giplO7WPb2ffGYIO/HRF/I07BzqjJ4JJ8ZmXHItTcYcDBT5Rv1OcFw45qGnwb4
	 abQ4N6CVw5yKbNLILBwZDMaWHEw7rDWjzKpMWqe9T4nxHKyAph6il42Y7ordjn1fWBdv6
	 JC1vADQ9an1b/F9KZbtRJ6bQWdiJV4TqBRlKujodYG6V8358H4vB5W9JKELTeBo+yCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBJmQkm9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE9E4606A32F;
	Sat, 19 Dec 2026 13:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBJmQkm9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 460DA1F000D9;
	Sat, 19 Dec 2026 13:01:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685292;
	bh=3TcHlvDId1nS1L9n76S8E1noVnmOE9DdbU05gz3dO+0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oBJmQkm9QpTsQl5GEEvCxJaagVPohburWu+t2ssTlb0T94GKPdP+sXVSWPbUG+0Zs
	 ats8uVwTItXKr9GDX7+k/8p0FljcbZyOOOtd3J11Ko0i2dE43JljRzMv0VjQEUjde4
	 oviaNAXRax7sH9wm72+aJUEWV/NX5xgOtO8pxB8JDiQ6Ke/M5LwL7Jgl/z7GfhaQ6H
	 mT3/bXNARtRzRlJk6f+JR/uqNMZEMdXeP6UkPGTlHCmAr7qFYOB4sdJbt4YUde8Vee
	 bDh7hfSw2R+2CKyfDxDQdD4mCytC6oJG4S65q6LZa9paLDaNKG9Z6H79rDyq9Ozp/h
	 ObvICeo4+K8SA==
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
Subject: Re: [PATCH RFC 10/83] net/smc: don't take the socket lock when a pipe buffer is released
Date: Sat, 19 Dec 2026 14:01:22 +0100
Message-ID: <20261219-wertzuwachs-baukasten-pocht-f32dcf24f196@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278570@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-10-363587629cf2@kernel.org> <sashiko-outbox-278570@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1967; i=brauner@kernel.org; h=from:subject:message-id; bh=V8eHe6cSiWJ4xi/UghlPbfP32zkGJ54Skn4aViGOTL8=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoAj42MjpbxqI+NMICsz7mg6+OjR81srgRRRJ Z2YYS427+6JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaAIwAKCRCOsFbVPuyx LY/vD/4kXVVvdtB7qffb85IO0ZqwT/FR4phmO/D3JT8BFZ7oKsXo9c2qKXV89/FVy6VUOmgXib9 OHfos2sRGw4WtBXQ+gEFWQM5fWTN3iHTjjKUWx7S+MUmLrpNL8aFyz5zs2h8ASW0aTDsQHzibUO GJg+ktVJyR0iUioPl/x+5g3NoQBk3hg7xGr+qcjb1T83wa3xZsffMOBliTDJtyl9l1yY5Tv7hNL tWLik99sOmSedVKMwHUEz/5LnyJz+P+s6oubLnxAYygU4mjT0s5ArLTrz/XGPYkbIPAz212coxP s1M/F7aKO8EbSVh9EUeyCPBGpK8R8Qsb7/wcz+7r0/0d6Yew+9D7DDFlZyFYfQDQuaHHJw35Fm4 8ymPGnNUdY3GOAZAJdgq2PhTgKXDrVPR2xS8PFGSpYueEKCFvrAkyNgJwd0pkUVEsfVXPQdykVi Jqrim94SAQXod9zb5HKJ6WiQryaK465wkn1158vkxyb+Nbn/ZQFPKiVuBDYAoc6KaQmDoZGbIGJ TCdDkdOxVt0GLuJrFIsCdjdzKS1dQRCPYJkvk2Cq9JoewmY7rSd5nW63QaKBoqdOBxPsqaeuTkl W3xVUVPSvfOY9tA4F3q9N7d5ENsSSHxFDmHFgAx/tgWatb1vKa8n2NLPoTnOdUM2IilFuRcxGAW zj6qUqPw2z
 +Rysg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 07:45:35PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can deferring the conn->splice_pending decrement to smc_rx_splice_work()
> defeat RMB reuse on close?

Yes, then the buffer is freed instead of reused. The next connection
just gets a new one.

> [Severity: Medium]
> Can an unprivileged user starve smc_close_wq on a CPU by blocking
> smc_rx_splice_work() on lock_sock(sk)?

This is pre-existing. smc_close_passive_work() and smc_conn_abort_work()
run on smc_close_wq and start with lock_sock() as well.

> [Severity: Low]
> Does smc_rx_consume_spliced() still send a CDC update per buffer instead of
> coalescing the batch?

Same as for 5/83. The cursor moves over all of them in one go.

> [Severity: Medium]
> Does deferring conn->local_tx_ctrl.cons updates to smc_rx_splice_work()
> break OOB skipping and SIOCATMARK after splice()?
>
> In non-inline OOB mode, if splice(N) -> read(pipe, N) -> splice(M) runs
> before smc_rx_splice_work() executes, smc_rx_recvmsg() computes the next
> offset as local_tx_ctrl.cons + splice_pending without skipping the urgent
> byte at offset N.

No, smc_tx_sendmsg() doesn't send anything after the urgent byte until
the receiver has consumed it. So there's nothing behind it to splice.

> In SO_OOBINLINE mode, smc_ioctl() for SIOCATMARK likewise reads the stale
> conn->local_tx_ctrl.cons under lock_sock(sk) and returns 0 instead of 1
> after the pipe is drained.  Draining conn->splice_bufs under lock_sock(sk)
> in smc_rx_recvmsg() and smc_ioctl() would prevent both regressions.

This is correct. smc_ioctl() has to process the released buffers before
it looks at the cursor. Will fix.

> [Severity: Medium]
> Can leaving conn->splice_bufs undrained in smc_rx_recvmsg() cause
> poll()/recv() busy-spins and extra scheduling stalls?

Mainline does the same while the data is still in the pipe. Now it lasts
until the work has run.

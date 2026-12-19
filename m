Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685554;
	b=MpCYu5VY6Zi9Atu9ti5mO8Pzm+/nctXNggS32KssvDSguTJsXMVlqh5V0S8vxGA8jTSo
	 R4iV717cvPMIk206JbnUDXFsquFxg/rcjZBHVzRUdYzpewUvlfyby6+fsxvIJKpS+OPpd
	 7M7py5fVzUesWd20FAZ3MCIWDOz69JjxcjXuU/ZHNRg8CzekSBTZ8W1Kb7+wTsWD/MLzR
	 odtIqMWM/3f6LlK10zE6m/hC74Tx4lF/2lF49HyKH3693Dsb8a89h/5GosCrMAyYL9O50
	 /pZx1j9sPdWuNuOk9gNH4Ccut2aUUrKVhiSheDI/2xfScTnJufB4V7ySEbE4MxIh/ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685554;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=ExI8lIChA+fjL61lOIrGSg/MSeQ7dR0lJwBByhu2mtI=;
	b=CcS8FqeoU3xJe7bpev4loQe9VAssK9W82DfUOCskb7hpUFNZlrq3pinYmceB1i4/pVoW
	 63Nt6fNihmqKRjeUeXPRsvXjW2edZ/x7fnAeQCeWoV67ixB4V1pwMMnNxI4GH+V9foeXP
	 0bIeA3WjewrapfoKk+IQfCb07HzGsP5jUV/2HKWFz9wOvXE77irAiVzFKGThnlRlaGs80
	 +KNqzBnT/vUMMnHRoSk8hYAWFqo1cWkH/ZwUVS1P/c07BHfhOQKACoU1wYrrpDRjd6QkR
	 09OKFcYOZCWfi2KvdIwsl0V7FMBjO74wZFJgDjFqa5798SvNCKjYbTuIaOuIBqKe8ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSrIzHv7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B5C606A332;
	Sat, 19 Dec 2026 13:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSrIzHv7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1665F1F000DD;
	Sat, 19 Dec 2026 13:05:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685554;
	bh=ExI8lIChA+fjL61lOIrGSg/MSeQ7dR0lJwBByhu2mtI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bSrIzHv7bVosij0v78HEec6J3ublYibR9PxBco6SBsTV9cxUKAYALwZ1eWtczTYyL
	 hmGNiG+4hdjRnRkVBG/p9w9OtqmWBSzfuenGjK81gXdWgQE+e2hQ6bVxyWyvxjOqs8
	 at7HEPxq5fVWb5iQWOPCkrFvHo4VgAFXds6eqb69q0eeVWl87kpAASyn3ajk+cZWkD
	 TTAwG7prePD9lMv8nZKGq0HJiL0QV+6/XptzDIkgSOaTUBOx8QzzJo5ziLzOcBa/sG
	 zQ8JFiTwD6QC68/719Kx9zEMMSNCq1GWVXjvKyt61cu2DeqNUnRPpHLreM1BhD4Ihe
	 /h8XlK0IgDNEw==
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
Subject: Re: [PATCH RFC 36/83] pipe: let a consumer claim the buffers at the tail
Date: Sat, 19 Dec 2026 14:05:44 +0100
Message-ID: <20261219-tauwetter-basen-strapazen-a419bcb94d6f@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278591@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-36-363587629cf2@kernel.org> <sashiko-outbox-278591@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=990; i=brauner@kernel.org; h=from:subject:message-id; bh=ExI8lIChA+fjL61lOIrGSg/MSeQ7dR0lJwBByhu2mtI=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoEphiqAl19tEZaTuOjtKE3dOXmCF3msQKIFD 7rlU0Zz4luJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaBKQAKCRCOsFbVPuyx LYEyD/4zRX976WnIYcEHxq5UUtAdfw1NNG770ez+xujEKDYcCNeY+KZKBlh0bediOzu/GMFxttc ViRO37ybkb2ihiRJfdiW42BfHKFsFPiGT1h+KxbMwR6O6B5T2Ms8hxP/dJC2PLiFc/idO5IjygJ RcMgunTsE6lIsaCV0C7+NDFJqgVQbAy+29ohWYP0dMaLsNC6/bRDCKOkkgZnxUSFjBY/I0ET3fB PGBz/NlRuqYESJ/2TcOs4dim96AJvCwvmP03xnFh7batHtiCePsfz14zKoFP9hmjZmPtdbAqd2Q 2BQVfdLB0w/GCCeVpQiCKdn09nawWEPvPAsOBHVeF5/ZrprOSw3228VoWr/M6wQs5aC6AsjU+Yj k7YlVFS/bwNf7ifsifaoloWM9Z4d8lFWTcXvU0sIE1yKSLqS1XSjLzEU+IiH6/zahfysUYUwDaV o2wqfusQU3bom9ZoUgyYBCOux72qkDPcQs/f9Y0fTJ54tBwo0hCt89e40HMgkGI87s4xP2IK9Np Xzvgm9T/QmY3GxdtdgMVEMknWJ5yPPF9JqYGCV5ETO4Tzg2GCDNzgHIlcVFKqrHg5eGEKK0BtPL NWw4DKuhkcsP9gHdTSEplWvj2V/MsAFDeZXUBcRd/WMsfYZujxDQe0yzGXMph3IGH1YFi+ONjbf fqpf513p8qx
 GQUA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 07:55:41PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Can the unconditional set_bit(PIPE_CLAIM_WAITERS, &pipe->flags) bounce a
> hot cacheline during an active claim?

That only happens while the tail is claimed and the numbers with 256
readers look fine.

> [Severity: Low]
> Can latching PIPE_WAKE_SIGIO here deliver a spurious SIGIO on an empty
> pipe?

Yes, but SIGIO doesn't mean that there's data. Another reader can always
take it first.

> [Severity: Medium]
> Does multiplexing claim waiters onto pipe->rd_wait cause O(N) spinlock
> scans and spurious wakeups while a claim is held?

Yes, while a claim is held. Nothing is lost.

> [Severity: Medium]
> Is setting wake_next_reader = true after pipe_wait_unclaimed() redundant
> with __pipe_unlock_wake()?

No. If the next claim waiter is served __pipe_unlock_wake() doesn't wake
anyone else on rd_wait. So an exclusive reader that waits for data needs
this wakeup.

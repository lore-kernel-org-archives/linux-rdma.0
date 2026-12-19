Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685687;
	b=vCtJEULg6LBGq4QFXVzxUytzOP4wF1f5F4OFvQviNpnobOdOPwK/TkVR1VYBd2OsXKIL
	 y7SHkKIBxVQKKUmFgtlmfMbs5RsdQCEVoTA6NeK/0u2fq22tcBbSnRWcVe4BGZqfGyvrX
	 uxZGa5YYGelG1XptnDM5TPtWPxNBvSboqAFQiBWIH9MacofIA85tyYcjYKSyRbaxS0aBl
	 DqwmEvaBLQksTEuxg8W8EmT11NVRKMFIQEzXcAByWjyFLz18sdtWR2/OIqIsIgFSQ6VGo
	 zgWpyiVehKfLCdsYxWjS4CvZRWYwUPxsAvbbo/mMLaB+dZw9/gnUFnbiH+Z/n9OyjJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685687;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=4kQfxmlQSbNRPLt46g/oOkQZEnvI1pSHAHWwclX/xfo=;
	b=WrnesyVUt9xUzdbWusFyBuQlKciLv3mPpYsFmtQvyOzlYCk78VBsUAlV9zag0pOsk7IO
	 8QpacwjTVOo3tSH7qQa+tAKYxnMOcp8VL/wev/WvG+peBKPFOmXl0iIcUcUzIm4YEpnCi
	 Q6R7CAXjV973S9X+GXGT3uwaLZ93KbLukK/zA8GCMKaeyS5nDQ3Bta+r/msrht90ama/u
	 UpAln44gr05v6udWD0XBvb1qKm1QEUHGKcypsvb/nvfVaeCPAycfDLCvuU3spLkf3cUjF
	 80Ol7MwiUETFMWtqfVnOEju4JN9+KQMVgDcAj0CxdOFe78nJnkuhLeNmaoW1JE1Kl9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bigyUDnU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C42B606A32F;
	Sat, 19 Dec 2026 13:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bigyUDnU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB9C51F000D9;
	Sat, 19 Dec 2026 13:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685687;
	bh=4kQfxmlQSbNRPLt46g/oOkQZEnvI1pSHAHWwclX/xfo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bigyUDnUQvZCMIqksRjAURoDG81vPNJBLcUoUp+8Y/Pt5gqE94nc7GPv5OqcClv+g
	 cHG+obcyKeUIQmxIFRScpeCJv7ZnaXOlHLI9Fc0+2XTEQ0y3viDbWwfikEPaYLfU0p
	 LJl2hjZyV8CcMT41l+2rTHdIz4CS3M0vZakMEUlo3M/VosmWq7UvNKnDK1j1ekB4sz
	 osf+D319aZu59GeOdVg+uLpijrSr883zBvj6L1/EoWN9GGTiUyrNaXoirhbtg9hQKQ
	 xDurWOONsZHFc3IV4/QU8Wd7Vgio/HJbBWElOtCsAlzw0LLad7rmkJfDA4cb076cFx
	 YxqRp0VPmmJ/g==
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
Subject: Re: [PATCH RFC 51/83] pipe: don't take page faults with the pipe locked when writing
Date: Sat, 19 Dec 2026 14:07:57 +0100
Message-ID: <20261219-anspielen-gekapert-beleidigen-541526f62efe@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278600@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-51-363587629cf2@kernel.org> <sashiko-outbox-278600@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=211; i=brauner@kernel.org; h=from:subject:message-id; bh=4kQfxmlQSbNRPLt46g/oOkQZEnvI1pSHAHWwclX/xfo=; b=kA0DAAoBjrBW1T7ssS0ByyZiAGsmga7IAWN5XN70tLUhNpbWtqy05Op4bgbUA1COtjRqe2bKX 4kCMwQAAQoAHRYhBO27a3LjkS29V1IRMI6wVtU+7LEtBQJrJoGuAAoJEI6wVtU+7LEt0hYQAOfx BIf9GLHbI0+e50ERilVYIgW46L1WhU4InvjY16ZAORjeESB6f0jncIChHCAW87gmjdEQCKkf+E6 VQ/7U5QfmW+1T49bWwACcP4IdARIpg30mcNop4h2J+Lpli/owr9l8ltyTN29jD/K9AB0Yi9XySZ YpiJmQMJk6gOYIVH1hu2AzfktIuhJqMqOw4bzmDmxVRrQIsa/Bku4H6eqWN2sbA9kQVwPNk5DSn 0bxZlzHA5V6QY+d5n8FyL/XIXpES+cKXC5Fj/NWEeVbwjP2jS8PTuxH3JFfH5tCOZhvBqGg0Ow4 XR5xGOp+wpW2ieFd9aZxzB8K0HiqUoPUc/dYPLkDyYt3OgN1U1BOSbgKEqUF5dHixK1zqfGd0ed z9bjFRQLzGI35vsMf3yoLiNpdXJcG4g7bWaDqR78KuDWFTqpNdlIRjs2vwcs540TxzEz5ePYEd7 JCZUeeqipY0TuGIDI/E0MpLAXShvhNHI/Lx7AxyHaTSQ7cRv7tUExayq6TR9sYbplTd3535e7QG 04F+Jsr+HUPUq+qIKDGZeA9LY3Yqtsv6RZgEE7Y7u/LYY9xwyx31uMr/J3EvPUcD9r1/kHlGEmc tWRnbW7neLKyJRj6eVwBB0JBUP0l+9Js/Uf9nAROev93MZP+uqbPOZC5mPdJI3LrxmNtcpDSdZK huQoD
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 07:57:37PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can this continue skip signal_pending() checks for the entire write?

Right, I'll check for signals there too.

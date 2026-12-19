Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685859;
	b=S3oDX9AR7pcjSeGV5n8rDSe3VpU/8EUIivD/YX9rcVR1zDUBB6Ehs7Aj57imv95L1nrZ
	 /t4apTIiozhwZSx3UHoA91NVi6vE8nu2VruWcjI+uijcB7M1UaO/B00xXmbvy5mraCFXP
	 y9gf+uI4ryhs7vmOiMBQcAWjSmrYEBj0zaAs1Y3r7z7KVVgIyiRto5azJB7oCwtkNttMX
	 dILCdYes9vqFk9Mh5xNgvRRntz2Z5d/QXwylVIqM1Tt16YiRuv4EVqSoo6fWulZifjNap
	 9T7/+c7ryesjXonp0RIJ4V6Xq93cRfxkDuygodc3hsTabV2TktG9YsRiWzGQsHVx86w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685859;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=rqm7b0uSuw9AOO7ENW6pI7tmwMlQtIgGCP2GDusVQGA=;
	b=Ak8HlGbW4QowgrHcSSSxrrR6ssLo9bJ45ZAmKIRayoVXo0VTHWJL/lWYJAyh6ZLHhrp4
	 9Tx5+SaSYzuVvVbk0tl8Tlfjlnv+uo/yD2E2a3DgwDB4PmNqT5UP99f2F7I5tGJVcFC3M
	 Tie68u+N34p2EYInD77yw9xvlld+XIpA+/KBOyi17ziZPoquUYR2CAH6M2W2aOB7EPI+g
	 8h+u5vg337VBYeCYiJQpApcXgR42iEvkk7HvE4S2FgmBu6NxteBDpivRWCczle0WZr0UW
	 KnpUv0ezTPVTMjEt/5zhuQORof09Inh1fzlX6BTKd1vwVUDvU9paO4XeF4pTsilK2aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzVtcgX7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1963606A334;
	Sat, 19 Dec 2026 13:10:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzVtcgX7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 418D91F000D9;
	Sat, 19 Dec 2026 13:10:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685858;
	bh=rqm7b0uSuw9AOO7ENW6pI7tmwMlQtIgGCP2GDusVQGA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OzVtcgX7zpL2oahlmrxO8PMjmFTQHNX5N5/+1Z+8aLmTMeTc+vJTwgkoavkD2gFee
	 jdmRZyZQDsJKc/hTFkt3nmuGtCtJbu6MEN+R4i8iXhtKJXlrazJDZUkB6PqIZk9r0g
	 NxPRFrdI/SvitxVs4Sywsk56n03w0MUG672PfpAOX74TQT5zyL4Jir7srmPhIxOWz/
	 Smy9gZSrbqEaFpwweYGCwJRS0idrBJadMnl6o+xdOf0TQUD0UqCQ+HEjPdMVffJd7/
	 u9d/8Bf8IQpk64YLyFjtO42qAZKOVDl5oLhr64CtvxIgWxJr9kjGLMNsyLbq7gf1WC
	 17nOR2/jecIng==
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
Subject: Re: [PATCH RFC 63/83] pipe: don't allow ->release() to sleep
Date: Sat, 19 Dec 2026 14:10:47 +0100
Message-ID: <20261219-hergeben-rufen-einstellen-d13e0677250a@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278598@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-63-363587629cf2@kernel.org> <sashiko-outbox-278598@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=428; i=brauner@kernel.org; h=from:subject:message-id; bh=rqm7b0uSuw9AOO7ENW6pI7tmwMlQtIgGCP2GDusVQGA=; b=kA0DAAoBjrBW1T7ssS0ByyZiAGsmglmiLgcOozzVfchUEp4FYbaKiCYVxb+F9jZ30BV1tagt6 IkCMwQAAQoAHRYhBO27a3LjkS29V1IRMI6wVtU+7LEtBQJrJoJZAAoJEI6wVtU+7LEtI38P/0xW C1bScIV0rKR8SlHaE3Zz/2mxct0cLUDAHsQndtHxmbfHtzXSWe6Dmxh5Y4qblfkakvShnVvAGbZ PlU9gAm9/VzWjghT5KrI6plbQHygB7kO8TnBJwv4Ryk8BIw77YouZ/yB1e97TfAzGzJOya7MGns j1NMPthxhuX5ozUKRIaiQf71UF42gFYFgbN0SxZ5ljqoZ70qk4JqFWON1M7kTYVxHtQwpoqGE7D /ooghPl4+XZzPaUmlwyXjDHww1lz7T4QKwhzThP1PUsbjBBuUammlpDeu5rcRdH8G0HENSe/4A2 LI+VhP+vQUyjffCdDHi/6Yu4mRIy02HGGx7JqPDedjdK7p/iUfSFbSQhZjX6cfsbXtIu+iARJm8 E+YmKV5cWBcen0IYSAhKwRBD1LeFZQ/02Phlibl3jRBRId5defGGDbSSFGBbv/PV0/QOZO0vB2m iVB2EdMR3VZ9UHvAIpCxIyPO8v5OB/mn7XqXmu1QPjmVgYkgVoDyjiLjn97dPVGyh+KqOMB17pm cxTufGt3HcNr9UR05TwVRW6zoVgL0gzfTOtYNOFgSujzFxNBRaxZkz/v0ofAm98bpoisoBKZfhb hYCu3swpNN8shiTZ9FfhnH2bgwff3+yW+kbuVR2VXdPNuPbWmIPdswgs2QdYWnIM9ccXDPOFTid 4ww6F
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 07:57:11PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does calling non_block_start() around ops->release() break CONFIG_PREEMPT_RT
> kernels with CONFIG_DEBUG_ATOMIC_SLEEP enabled?

Right, I'll skip the check on RT.

> and logs "BUG: scheduling in a
> non-blocking section" if contended.

No, schedule_debug() counts an rtlock wait as preemption so that one
doesn't trigger.

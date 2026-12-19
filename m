Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797684986;
	b=EOTJu4dPMA4zi5pw2mClt3g06+jRN8L1bfBePpVye+uLOGdjOd7ZylnrIoCVAzRdl0Gp
	 Bnk8MgLDW4VYlBMvRocBv0xXe4477NjDKXP6ExoBYvnzhOpHwYVWUI2mVjDv26PAbob3s
	 7WU/Y5oFGttvrajW5MIB7KNZ1+PFG26P1M0FO0zIeRCh8MnMLniHOa0Djk1UbpmxyIWCC
	 fzTVA98Aw2cdrHMZUlylBhUOxZAW5RrWAfcinqhRpu1QeWg1dacOW5sA07tv81a/eW+N2
	 +PDJ41Q9skLkUyfp/n0eszhVxMVLUba6gKY7YZdZU3S3LFV5rxlLY0BpZRpmRxnPRmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797684986;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=V6CjcEd8Rxf9t68t2/97H16pbcEdxLsE4X8yYbuaqNw=;
	b=yC8B6rXQVJqXBcP62aGCZ48Uan6tDkxGHvzNDsSAVgX3qx/P3a3uXJx4mdFyO1qVZC9w
	 uinj+PBTbx7N03lldbnBLxGMqubeA8l7Jmb02zP9o+vjp0h99oktEuwhZbPEwDJpw9RJ2
	 /9pK1+Au03C1US3Rz10I22rSpVVioLQwEVmg28SFZlHVbSpjbMml4wyy0rf2gxFjtHiAk
	 /XglVSKOUeQA/ATKRkCBwKcF9lPxpaDVl2SS+o8akDjhz2ur8zydFpdspoTZE/GfpieA4
	 AiY640AnW7WhvjrSrbF6iOSatFA/5PUSarOBgOjxallZcKQrjNgUu4FLrwbjSvSebaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsnYyMMS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DEE3606A32F;
	Sat, 19 Dec 2026 12:56:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsnYyMMS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7C761F000D9;
	Sat, 19 Dec 2026 12:56:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797684986;
	bh=V6CjcEd8Rxf9t68t2/97H16pbcEdxLsE4X8yYbuaqNw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RsnYyMMSvOLPtqWk/2ZEzhGO48TqJwt4Hxw890UIcd0ZH1xEHZfM08+yzX6ygYOKd
	 QdsE/uXC0dhESVpVV4puq29Hd6zCW3wt6DnymRuMALsNZDKAutrWdIU0L5mgE2CFqd
	 uiZXx+dYVZMmGEJt22oxfBwxe9OO/YDIErD816pQyut4VxUgIKjR9ppaOwl7CGYCey
	 nLTNo02j5C0Oaw25cuklRWU1IPolZVv9+1It6MCPAK6m/qWxNBjUopQzEJN+Eo5ZSV
	 Pf9XqOLkgZw940JDycX/5pEaQlhU1cZIikL7JkueiU4C8uuH+wlK9zHH/WH7mDoNWQ
	 SUUAhLZIld3tw==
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
Subject: Re: [PATCH RFC 09/83] virtio_console: don't wait for the host with the pipe locked
Date: Sat, 19 Dec 2026 13:56:16 +0100
Message-ID: <20261219-report-kuhhandel-anstreben-f0a3f00d5a01@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278554@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-9-363587629cf2@kernel.org> <sashiko-outbox-278554@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1188; i=brauner@kernel.org; h=from:subject:message-id; bh=GaxmwWSoD+6S84XYO22K9CijzKnzI/kbRbW4+tnSOQ0=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJn7xjxiJY4zmO6lBEYtxfvZvvbU0C0f5kL9W3 k9BPOvWuJ6JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayZ+8QAKCRCOsFbVPuyx Lc+jD/9ff4lNmbpO0d5eL3AKR8JQrIq1FgL9tRI7dOOAt15ucFEeaOQypmuG4B49nU6qzyGt1xf SGSL1VFKRqrHo56X+P/My/y6bVJR8hOeFYOI22fEsdd6/gUtLPjrEzSNYdYByz2L2FjD2DDEoPG yZ6Bxe/E2bPm5sW8Us8cU5lNn/tCjhdxytB9OHlkn+HbDRyLZjtHJ2R39Fp3TZSX4TsAgiK4aN6 RkcRu7gpX1egVm8vTCHex/82paKfkdyQbgzLE5NQV1IBqPfJ4eMv8bV5SNqOGAhbRHpxCMgjTG8 wqdmZEn3NOwjeDc05dLiyWOc7uym1o3iJUtQyiGniUAqBskPxZxS/kUK7V0BFe6kWHXEyohAqXy kFFUZbZ5cD1b7v9UxRykJCKAbq4ALbzG1qP9GRuPJ1UDcX/qLHyeuxJ82oJ1xDIgQpZsWz6hniu T5pYxYy/B1il0zp1BEK7xzYYzvJkydpukoQa4NAoB/H5QyBjvr2zqgeO8kmpQcjz8ccvxZr8clD 7V8WqzmYIcqIJNvZdfG3wOcUntr6wcLX+V6T0QA4/swlzCVJ5Nw53+s4jXRjiCstTpDkOMpj3a5 Ai+CiR0I0HnVALmMiXWA3iF7AZQPGCv7d8Drr5u8ep+d/G+cc2z/L2ToWLIel7mH/7UB8TeC/ZJ oK26pLsbRA
 J3gHw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 07:41:52PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Commit eb5e89fc70bb ("virtio/console: Add splice_write support") had
> neither wait_port_writable() nor pipe_lock(pipe).  The lock-held wait was
> introduced later, so should this be:
>
>   Fixes: 2b4fbf029dff ("virtio/console: Add pipe_lock/unlock for splice_write")

Yes, will fix.

> [Severity: Low]
> Can pipe_is_empty_lockless() race with pipe_resize_ring() and return a
> spurious 0 on a non-empty pipe?

Right, 27/83 gets rid of those stores but the backport of this one won't
have that. Will fix.

> [Severity: Medium]
> Can port_fops_splice_write() now return a spurious 0 (EOF) while pipe
> writers are still open?

No, an empty pipe has returned 0 here since 68c034fefe20
("virtio/console: Quit from splice_write if pipe->nrbufs is 0").
Mainline gets the same if another reader empties the pipe right before
it is locked.

> [Severity: High]
> Can a port hot-unplug while blocked on pipe_lock(pipe) cause a NULL
> pointer dereference or use-after-free in alloc_buf()?

This is pre-existing since 2855b33514d2 ("virtio_console: don't tie bufs
to a vq").

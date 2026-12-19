Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797684937;
	b=4yK8jXEkVJcNxgzZ39i9DhuSgMDiGnErHfh2lK+7Qjlrj0E2puKdfvWWerVbfqumcSr7
	 NOUs/DIJKHqEhtDxbkigBVDv2BuGY0xFfztHpvOYsysIkuNAWWoyWSBwLJBmtHTK4HN40
	 9PYx9cAmPlV/1qPROu887KgZ+ooh2S0aXsk+iUkvBSxhILF7t/a5KpSHzyAKcu8nzqXPQ
	 KKOtMIBz1Ws8PqcsIoPy63a78TJ6eBIwfijDGMoUhKqIWo8dMeFmHe7fBgt4+s1jwjDWr
	 RQ5bWPBjpURSiZQyR8d0bxW0vwA9k2Vt8wLr/15604dX77tLM8AIJHLqEZclqZinMrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797684937;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=whA//eQM/py1jBNdWqDze37Ooeq0pRUwlTxkjaG4fwo=;
	b=CgR6p1WVRc6mFH+DOHvpXWT60TzbNWpY0GcK7BhRkodYNzYqlGxjyA0qd7Yz7yF4ka5u
	 wA/zV217tqwpRIsl7OjGv9AeSQEM6Og7dYHh+e5txiJT1xc68W1aLroB0d/CoF1FEew4/
	 dhbsDXzwlrVFwlaNJQqKkqJpGR9HQz3GeBCPoDEdeymXOwIhg/nhiET8CUk9YVcPlTe7c
	 SKD4XYuTl4Y/hGYAOO9L9JJB3WH3LLSBLrE3m4tD4BEp4DF4uikVh1EanENkrB/I6BNEl
	 xzgikFDxCu8VAlMdv1+azrB05/zu7t4975qhc1w0k/GtYjCWVE709VSCmaoUb9QtOMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZpJ7Y3Xf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 384EA606A32F;
	Sat, 19 Dec 2026 12:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZpJ7Y3Xf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5125E1F000D9;
	Sat, 19 Dec 2026 12:55:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797684936;
	bh=whA//eQM/py1jBNdWqDze37Ooeq0pRUwlTxkjaG4fwo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZpJ7Y3Xfwjy59mBBMVJXnhA/OqJ2j2TCB2p+qPL0eHNBXhSn/JN22DDazt09u/xUN
	 gq4safr9W0XbKuPXUi0pBO4TRTgCdlgPS+X7lP61xaS/HvTTLzNPn69EopxY3WB04J
	 +dOseXbvjSkm+tTed7qkElAW2kjjb5QNgZKpdBMhhCuujI53XWg9Ea5DlhmtpGW+5S
	 qIbAsp8KhTUeOw7Dby05PVrqilvaCa0lu5sNZobinSFQO5sGFEqKlKQuAQNYSU4vLz
	 M2nP3LPMPweWNheJcn/hb/2A5KFbGz/EgT/4YLnzxlwUCufIq5ndt4MsKdicUatSOG
	 dfXPvForgUXuw==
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
	syzbot+1f49e6ed8370198296d4@syzkaller.appspotmail.com,
	"Heiko Carstens" <hca@linux.ibm.com>,
	"Vasily Gorbik" <gor@linux.ibm.com>,
	"Alexander Gordeev" <agordeev@linux.ibm.com>,
	"Christian Borntraeger" <borntraeger@linux.ibm.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	"Eugenio Perez" <eperezma@redhat.com>
Subject: Re: [PATCH RFC 06/83] pipe: annotate racy checks
Date: Sat, 19 Dec 2026 13:55:26 +0100
Message-ID: <20261219-kursrutsch-aalen-seltsam-8f739d781221@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278544@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-6-363587629cf2@kernel.org> <sashiko-outbox-278544@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=365; i=brauner@kernel.org; h=from:subject:message-id; bh=whA//eQM/py1jBNdWqDze37Ooeq0pRUwlTxkjaG4fwo=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJn6/AXmYOyhuPBdTZfNzaAgO4Zi5kUJFRhfIN SHmHbORH4mJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayZ+vwAKCRCOsFbVPuyx LeJQD/488cs0uJ3ZPe499XyKPrdhkzkLCD4zQGCoSZVrxnxlo57OQgG0DWZaDLibdBJxxq2ywTc DfMReBkaIyc13NeLL+s34fzddN+JPe6uTCb32SpSlpyPqIF6JiUV13sGoE4+t6deHm0djD6R+ZQ KdQ3naFP2bIIsTvBwNq6GC9ukPI/F0hf4UPNz83Yihue2GbigFhjSPrfkozUBUPUrhLWQ4w0gp1 DgrAPrblAMP8zxb8HA5sGnDNNooyYmeaGg4ijEFqKfkT9D416UQQIXoVEk4OK2iba1BJS33ORzz VIh3lwoLrOBTiwwBtI35S6bBt2+1sJ/QaPIQAIxY+8dd+W/OXaycn1sYPEFks7EbCWoadN/mENb xzxi84xKu0lTFrQEf2pUf2CRotIA9qBMV7istvUL1cade8Hyilvk5Bi5L6V/2p036KPyPhOUlUB 30JxPqhYhK+ifH222XdmsY3z2H7ZkXc6RloTld4x/3dv6PEQozFMwzKAikEl4+jEXAT2IeBpTar CxLK/J+akxymr6v3SZynCQZef83cZ/35q0Glw4RFwbsAJKvUdN7tgDZZgTHORtkA7lbJ7mpJanc Gi6b3g4IPEE7eUI0QmsoWtOK+5osUFDGWXOI3+ABnOtdmhnED73H4h5lLRv7DguicJ10/mZAjcg GiHl00vpCCH
 KYOg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 07:39:18PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Should the concurrent writers to pipe->readers, pipe->writers,
> pipe->w_counter, and pipe->max_usage also be marked with WRITE_ONCE()?

No, pipe_readable() and pipe_writable() pair READ_ONCE() with the same
plain writes on mainline. Only KCSAN_STRICT reports that.

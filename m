Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797684848;
	b=nvtOV+6Zk6zY0Lrgifx4dzaJQ7I82HDzBdLoOB7C+7dM34xGZJL0pdegcEYrp5PVYsPO
	 itmB1VKgx6uclfa5V12i453H5o8GkKq4M1QfOM8v9mJK1X32pLUb8srpNyAYtzDKk7bjO
	 cBek2NhGB5IMNMEwKDMmx0ImAaMv/ne7q22JkhqxeNDqcQkiNOZpKnygJPc8vdbPa3mLK
	 iyPKsIePw0+4/UnW576q2eGdldVld3pcNLU0SawCriIHCvNSQwhFAI8psqhKfPPSUpMBF
	 Ri6Kaf7moe4YIwrrgNdByOasJo5qnisaMswJvCAvJ3l+9HIWOw4p+R4wNVMJMe+zI7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797684848;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=VJKRZ5wFJz2SBRjVnj5gtlwMHkj4Gh0D5ZRyHYU0ZYM=;
	b=F3w2BEPM3qHMVTA4jf1DhvV7CRNIdSjR9PPEf3LWqf3ZDfdaLknBxzgEpIB2+nqlUbdQ
	 HvZgBMcfwvVYsMUwn0u25FlK93eHSvDlfqz//H5x74I3c99Q02rs2uvg9I4rQQpEYJL8W
	 Z+/KkdXZnNuBzQQCaf20EHhuSzmEcNPCVJuYmZlbmC2drc3rAcaB0GKYhsSWGnNPjWkKp
	 rM3WZ/gB0Rq7yVmbl1nAymFKloBi8P5xGnCIXbbP8EXHx24m9lmnRvkiWVQ1qP2uGrckK
	 m0Yi5kFtZvH3CXXvT1Q1aUSBYIkyJ3ZY1NLPyn35e9jTvcP/5su0u9MAdNqVQO0LE3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Eq78NnY/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F13606A32F;
	Sat, 19 Dec 2026 12:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eq78NnY/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28C281F000D9;
	Sat, 19 Dec 2026 12:54:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797684847;
	bh=VJKRZ5wFJz2SBRjVnj5gtlwMHkj4Gh0D5ZRyHYU0ZYM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Eq78NnY/9GaKT/+mS73jTI/58w4tVvl4YJGv+Zmy9kbjdR9J0Bgll+uHKKd8HAgv5
	 Dq2+75FH0UjU1UdC+NxSv5KvwybsYQ5ETPrE63RnsiphwRq2B7/Y57Kqh9M2vh2UzQ
	 MH9tj4fMU2ckrRSU/OXn7ZH/iExZ1Qr4HYFkLZU9Qv78FM1hLiCx6BXwXEFQAYMaVe
	 k9haUYGVNrgU7qiKsnix5OajxXp5ExqU10jg3eeNy52fokbNlR6U4AYelWrWwRbtcX
	 bh+OIDll5Ed2nYIgwMlodljlpTTWq2t3Gc2h+c4ii05WJVNNozzdvwx1zrhyeTQCHn
	 wlpYfC/Y2zo9w==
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
Subject: Re: [PATCH RFC 02/83] net/smc: don't reuse a receive buffer that a pipe still points into
Date: Sat, 19 Dec 2026 13:53:56 +0100
Message-ID: <20261219-unwetter-monument-chemie-a004561680e7@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278551@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-2-363587629cf2@kernel.org> <sashiko-outbox-278551@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=658; i=brauner@kernel.org; h=from:subject:message-id; bh=VJKRZ5wFJz2SBRjVnj5gtlwMHkj4Gh0D5ZRyHYU0ZYM=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJn5m9UCZnawueXbJeqoDhsI7YE+MXQNGnYU7m kAf0J/7iOuJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayZ+ZgAKCRCOsFbVPuyx Lf49D/0ZkhtUMNVPtIh7W/y8mqZd3gySxtKBE8luS5RvMD2nTmWtxrabuTN8510BxjYOMfi+RMf JK+gwYeLHbacHA57KqA6P9bqgV/NmeKZnrNciM+ZqoLZMBxgdsLrqis0g73nbW2QoaG0jJJg0Km GWWMULB0WaMRX9+IeWf/onDfFw2xgKKPKrmm5v2UE+HUnsd9hr1m6qq3d4lQs+IbvDjQxFTzLgz ZHJURVIwkWH4/Rl6aHVXMZyvPvRPO9kxcGrv0kbrE4BG40H686+MxgL34yoNN6BFm4Jn3uR2mt7 H78VZrg/ic3UxsJ7gAw2XdtF47hwjiHRzcQk5sQ+4JDwcrOLGRBChvo5wzPMB7YxAEFuXSLo9HP bCP1aLnmXaGgOB3KiTlxQx7vYfBu2NX1wvULEr7yNWfA7O9Y0aV6KEpWZXzJWoV3wbTgvHd0622 UmAPoRvwgI5RrbxziLVI2HixFpVqr1kvW8fZBtzwRvPz8zGMNqKXrWPt8t6zizWreL1JxH7+Prf xgefM17eRKd9HyflDmleAEqKNI4quBXtiatj7jOUG9qBzZvB2cS959b+ca3RNbDi35mDAbtxW4+ FJukkvJSfmA2+CxOXWAr2xtPAGBzVtIsSLGI2V6gDblqdn4AoBWTCLMkcznre54Sv379FyRkAU/ T4n1fSAWZoC
 e2xQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 07:41:21PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can smc_buf_discard() race with smcr_link_clear() and cause an RDMA
> protection domain use-after-free or NULL pointer dereference?

This is correct. I'll fold that fix in.

> [Severity: High]
> Can smc_buf_discard() let an unprivileged user pin unbounded un-accounted RMB
> folios until host OOM?

Yes, the whole buffer stays pinned until the pipe is read. But that needs a
change by SMC maintainers. The obvious is to keep the buffer around until the
pipe is done with it and reuse it then. But that's more than a stable fix and
can be done later.

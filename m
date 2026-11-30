Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051207;
	b=Yf7zk0JnwIwnt8WRTZKg37U2AeqTU7xX1tCjB0bE+PuSFuC297aVd4SFMGS/DNBFV+/z
	 H+hSWIevndAapHwXepHDWZi6Fot8PvfyvDUkWYRgzxIuN9MDkV0IZ5s42LAHGWdrCZMh4
	 rDY+pdVe3rHAWoIDDRuNzmSZQNb4tz2tlGncGb+Id92qwmPO0QuIR8ljNj969OWigK8m0
	 Ymw6qva1hArWr/4QHgYe7Wn93paGeNV2LlMeBRcS0qqU4n3Pkss9ReyDsGiNR1HnQtJw7
	 O7nPXhQ3js/rTyPo8PMvEv8VJfMuE/7QlZfGg77pumQQNNUh0c8S096JLcV7Nkqg4ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051207;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=qDLg3J0g+L9ob1vqxire/SR9XcS8J5JWTq314eMl31c=;
	b=xUyGtpCgYzmDB117BYdDbwC4xaHWhy2nxHoDLiF1BKmysLryS+hyPNEotMzHFssQxXil
	 IB7+mDByBrXC3rNu6lpE9BNC4T3YAn0P68VvM5DkWgq2DBK4088627RTmlE2FMHykVYB4
	 QihkeA0oq6yZQse2MPtHEYZvIHmOEKcRW66lXe5oJQoI/x/UF8BrX1kJQ6699ANMw3caS
	 8rc9LHPQdWNOaRSXTjThp4btVhmQvP80bwMAeQ13r4AR1SkQqy/z2wMpQ0EWKtAaj/liN
	 wLkTRgLgTriGGbVAZF0BvXifJY5Gjh2L1+gClDIvPHLPvDc428UPUZJ7lA23qjP8blg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="j8W/mUYb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6196A606A325;
	Mon, 30 Nov 2026 15:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8W/mUYb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50C821F00896;
	Mon, 30 Nov 2026 15:06:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051207;
	bh=qDLg3J0g+L9ob1vqxire/SR9XcS8J5JWTq314eMl31c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j8W/mUYbG1xkD21iu76z+CbGNBJWpc0tnS6JLhbkWCuz0zDRK9ouiix3cFAjOW8m2
	 AdosRdMQID/Buj2MpMjDOPxE0xmDc/tP9+EJLGSc1mfDhPbqOvTc2HVMEGmJbSF8DA
	 72EiGb/49BfYXP82rnNBPvye3Zy7gcBIDmgf6AfXRq2Og3jN0lYksm+wuv2Bd8hub4
	 PNR97rQDI184VTH9M1hQYBejQ8d7zzJZrg9hAvDb4tE57IVUl/75IXDSB2POPeIffD
	 Iifae4ce9YDEVoIzFSU8g4n7Khz55ydK4teeu++n9p/iEmzswWMuA+aVv+5zrr2Mct
	 p5RSG/D+sAuwA==
From: Leon Romanovsky <leon@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Cc: linux-rdma@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH rdma-next 1/5] RDMA: Add a maintainer profile and document branch workflow
Date: Mon, 30 Nov 2026 17:06:31 +0200
Message-ID: <20261130-b4-rdma-maintainer-profile-split-v1-1-73818fc6eeb9@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130-b4-rdma-maintainer-profile-split-v1-0-73818fc6eeb9@nvidia.com>
References: <20261130-b4-rdma-maintainer-profile-split-v1-0-73818fc6eeb9@nvidia.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.17-dev-d2b70
Content-Transfer-Encoding: 8bit

From: Leon Romanovsky <leonro@nvidia.com>

RDMA contributors need to distinguish work-in-progress queues from
branches containing changes accepted for upstream submission.

Add a maintainer profile describing the branch workflow and submission
bases.

Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 Documentation/infiniband/index.rst              |  1 +
 Documentation/infiniband/maintainer-profile.rst | 24 ++++++++++++++++++++++++
 MAINTAINERS                                     |  1 +
 3 files changed, 26 insertions(+)

diff --git a/Documentation/infiniband/index.rst b/Documentation/infiniband/index.rst
index f57387a92338..8dea1cd2e723 100644
--- a/Documentation/infiniband/index.rst
+++ b/Documentation/infiniband/index.rst
@@ -7,6 +7,7 @@ InfiniBand
 .. toctree::
    :maxdepth: 1
 
+   maintainer-profile
    core_locking
    ipoib
    sysfs
diff --git a/Documentation/infiniband/maintainer-profile.rst b/Documentation/infiniband/maintainer-profile.rst
new file mode 100644
index 000000000000..13e92e2b06ce
--- /dev/null
+++ b/Documentation/infiniband/maintainer-profile.rst
@@ -0,0 +1,24 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+RDMA maintainer entry profile
+=============================
+
+Development branches
+--------------------
+
+The RDMA tree is available at
+git://git.kernel.org/pub/scm/linux/kernel/git/rdma/rdma.git.
+Its branches represent different stages of patch acceptance:
+
+* ``wip/*`` branches are the maintainers' work-in-progress queues.  Patches
+  there are pending 0-day build validation, and may be amended, reordered,
+  rebased or dropped.  Inclusion in a ``wip/*`` branch does not mean that a
+  patch has been accepted for upstream submission.  Do not depend on these
+  branches as a stable base unless agreed with the maintainers.
+* ``for-next`` contains accepted changes for the next merge window,
+  including new features and cleanups.
+* ``for-rc`` contains accepted fixes for the current release cycle.
+
+Base new development on ``for-next`` and fixes for the current release on
+``for-rc``.  Indicate the intended target with the ``rdma-next`` or
+``rdma-rc`` subject prefix, respectively.
diff --git a/MAINTAINERS b/MAINTAINERS
index 222b7fc2c3aa..b0793bdcfbc1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -13123,6 +13123,7 @@ L:	linux-rdma@vger.kernel.org
 S:	Supported
 W:	https://github.com/linux-rdma/rdma-core
 Q:	http://patchwork.kernel.org/project/linux-rdma/list/
+P:	Documentation/infiniband/maintainer-profile.rst
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/rdma/rdma.git
 F:	Documentation/devicetree/bindings/infiniband/
 F:	Documentation/infiniband/

-- 
2.56.1


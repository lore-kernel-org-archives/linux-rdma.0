Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150239;
	b=JSR4NCe1JihMNLOZ3h1sVS9L/7390o7cH98GZhwvKa08TAg4hMtAlK1g+JfQFNkPPGrn
	 TjFYlUJMN4UD8brUBZMxgn/STn9u/G5igNz1urIhUPdn4igb3/luTqy7j0iZh3ww9Mtwr
	 FS3xl5uaRdbFXgi9ovDsn0DGhP31EVQRLp/oXy45CjWvqOr+xxtLXsm1LOXkIdNWfi4Ck
	 R15JCQJuevjogSsRvBLfAZyO4BPlvNCdmGonC+BCo03b1yIM7olUBqJai2zvSQzpqwJwk
	 iY9v5BXqWbvHUPt80iGMFn8qKs3mBwkYd/v1+JwdQEhJzUvkF2nvH32OvJn5xkKPGuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150239;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=qDLg3J0g+L9ob1vqxire/SR9XcS8J5JWTq314eMl31c=;
	b=U9hERLYZh8JTe7LhyEmoomHGQQGh1csie8xavp0YNn/QPAmDP3TCPOc4AEGSArbJTphq
	 McS93zh70VtuHBxa9/IbouFHic93MZ3sNZ6mywPYBNsZ8HoujUkt3jTISWEAdmjkQhiCu
	 Nbnk3hxPvAd1165Po7fWsh3gMwcDmgN3BoWPt23qkDvWm+yrFKYtONi3quLd8B+hoBN9s
	 /KiodELcFbZAvyAdw37jqIyIQ6cCKzrPiHu8Ap9KqYFHE/YAu+dvrXB+ojk1tHStEKi4t
	 nDOuP5p0b9TFnzuIxN/M4JmTBwIejNc7ONBeiH7L+M2SUGM4PobRGYOfwtuBW3K7AuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G/aObaDj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA97606A31A;
	Tue,  1 Dec 2026 18:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G/aObaDj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 231351F0092A;
	Tue,  1 Dec 2026 18:37:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796150239;
	bh=qDLg3J0g+L9ob1vqxire/SR9XcS8J5JWTq314eMl31c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G/aObaDjOkwZAj7XoR52kPuJxti+6lCRrcZmTwranXoftKwVlfUP2kodvhL/OmZeF
	 ppnv+7hNnXhwm9hhOGjT1nJt/UfFKK+LxAJczmOKboI7DESHFGWZzAci36i0UL+yIe
	 evMFP/Q7VG0R1urkLUyacAEUBmkD8Sn6jWbRULUl75evJH8XIPo2AS4FszJK8NpTrl
	 1fl6G9k4KMk6gz2EdxDY8J01NJD2G07dgBYdfwsei5y4LnDjaxussoXAuZE7DrsbN6
	 DKz6BMIXaCJfd6hz2voqDdDrJS/9HoN/fHV33YIppQPqpI8Ho6v8y2D1VRUV7XPrVb
	 NgjN1eXQHWJbg==
From: Leon Romanovsky <leon@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Cc: linux-rdma@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH rdma-next v2 1/5] RDMA: Add a maintainer profile and document branch workflow
Date: Tue,  1 Dec 2026 20:36:56 +0200
Message-ID: <20261201-b4-rdma-maintainer-profile-split-v2-1-4a2e9b5ee349@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-b4-rdma-maintainer-profile-split-v2-0-4a2e9b5ee349@nvidia.com>
References: <20261201-b4-rdma-maintainer-profile-split-v2-0-4a2e9b5ee349@nvidia.com>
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150244;
	b=vpmzaJhW44cuowG6k5/qiPf2MDUCHFvD/FO5eBYRNLQjl12Nc3ptYqh8ytn9nqdjTHnv
	 Ic9YJ/0ICTMKO1z35cJdmFP8DjWrbR3NWa8Loq7fjHdz0f/5lhm8rOcidyhm4qLh/rzrO
	 jsVFGbf71yoIfnB0B8/DZ2wapI7eaE8bRI2ebP01/jUux3A9c/3r7QEpcXjk7QqmZR4xW
	 GdVVQz5Bzlb6Wg/Cmmu0RAkp4PeWv2qeGCAT5JZtjj0gZfItnpnMyD/gJcmcSA8G5xNpL
	 wLyIlYnA+yYT6vnkYyfGMWO6Y7nIhlMDsJqHH4BAIP4Clnm4zyFEM39xfokV951hOJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150244;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=u7BEnobDtwA87ZOHWhTQUXfE9cAc3wuT1LFHtjRli8A=;
	b=bck360jKd3uwZkTEFMYN0L9f6Bk7IlQfTAWH61d2p2piP+WCLxPHOCv7oNwFoUeU8l7E
	 c1tnAgcKzRSsjZ+jOiunHkNT51ftMSKS1xhZ4qqG/lqq0JNbUPz31RxYS1JlDJOPpo7we
	 +BxFHuiu3JZfKVQp31H5Iyc4RFWm78ASDaWtrn/5ZF4Erh24ZR2TRncuFReh0+xN2WKf/
	 VlhYxh8Z6ERWiXtW5QY49hkg1GmIe/xCMcbAjdCqQzPf5LdyIPPe7OtQabPIHeO+8U+Kw
	 y0fmuAfGk4gFPZmw0q7EVizy4PIBSthGMNk0IvQKXPaILxvLiRH34AGkgpH2XmM+k9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9Ohd4bZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3023F606A327;
	Tue,  1 Dec 2026 18:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9Ohd4bZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F7E21F00893;
	Tue,  1 Dec 2026 18:37:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796150243;
	bh=u7BEnobDtwA87ZOHWhTQUXfE9cAc3wuT1LFHtjRli8A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g9Ohd4bZspoxt6pgE6J0p+dPX42y/B1DlE86TV9uEoFwbd8Ndei0+Tm+5nT5LZnlA
	 PdTi/dxR6vNGWmyDj8W4F6JxI/i2rMJ2T+fCgX6cVIlRsXAGhUrGol4ohxA1Ls6XH+
	 ssWRr4/XQ1mkJCzBNVb+pqb4gVeHzV0emC3TmbsLfoyocPCPzKxsZpnJhsBa2MhmCd
	 kv6CXZrPyp7pjlFff0htpRx5AFFZT4k0S9vbpbtbg3x0wrLdbeIo8Q4jsDChRg1XeG
	 ZFKfFJrA4YMLOR3R5FPb+9j5zh7tmc5CFRlXRQK5qBPAZe78KIf844XRFsG4Ztc0YF
	 dUMZmZ3iVCHmg==
From: Leon Romanovsky <leon@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Cc: linux-rdma@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH rdma-next v2 4/5] RDMA: Document release-cycle rules for bug fixes
Date: Tue,  1 Dec 2026 20:36:59 +0200
Message-ID: <20261201-b4-rdma-maintainer-profile-split-v2-4-4a2e9b5ee349@nvidia.com>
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

The fixes eligible for the current release narrow as the cycle advances.
Contributors also need to identify the origin of every bug.

Document the -rc4 cutoff for for-rc submissions and require Fixes tags
on all bug fixes. Route fixes specific to RXE and SIW to for-next
throughout the release cycle.

Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 Documentation/infiniband/maintainer-profile.rst | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/Documentation/infiniband/maintainer-profile.rst b/Documentation/infiniband/maintainer-profile.rst
index 1b566a7bb7cc..eef8d690c7f4 100644
--- a/Documentation/infiniband/maintainer-profile.rst
+++ b/Documentation/infiniband/maintainer-profile.rst
@@ -23,6 +23,20 @@ Base new development on ``for-next`` and fixes for the current release on
 ``for-rc``.  Indicate the intended target with the ``rdma-next`` or
 ``rdma-rc`` subject prefix, respectively.
 
+Bug fixes
+---------
+
+Before -rc4 is released, almost all bug fixes should target ``for-rc``.
+From -rc4 onward, only fixes for build failures or user-triggerable kernel
+panics are eligible for ``for-rc``.  Send other fixes to ``for-next``.
+
+Fixes specific to RXE and SIW must target ``for-next`` throughout the
+release cycle.
+
+Every bug fix must include a ``Fixes:`` tag identifying the commit that
+introduced the bug.  This requirement applies regardless of the target
+branch.
+
 Stable fixes
 ------------
 

-- 
2.56.1


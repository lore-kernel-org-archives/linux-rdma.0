Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150248;
	b=JDllW3LFqYOK7npnaZYH+I4rNbmTD7HLRo6Pk0gfaSQzSlrtPy3HncWSsQGpNQoWXVVA
	 z4Fed9IKpUP2OFQczk5E/Ry6l/nb1yII0OxQ8J++MZJbGCRPiOYib+stPZI1qxokoAnrX
	 sVDp7ann7aP86VVIGVDDBpNtCmCYgqU2PGHjEnOyVkOeSlpozHauq6xX7fF7Q5IQSwJYZ
	 g1tZJYQ1nljNb9KroEHZjTb++Rv76iPPfdMw1mYlV8XqSrdBFMr2awSyfN2sFTRmXNX5p
	 NAbrk47slmQXTgX/rrZYUSVBbYMMoKMMkqvU8dATcefOxL4s1K+dbCNLLhD4cT1cDUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150248;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=JVbXA0Gs3JE/YlD6WODwXtvQdKHQ8g9u9V1MjvA3NgE=;
	b=2RgDLvDHR4pTwogZG60MnAioL7XLoOoxVU1MJYOoYssoo7VYv/mAX2SkiErQL4qmCj9V
	 n6xcgD0vg3CMqNlAT6OeXmB7wFXf9XadvlSZlcN95NjbVFXQh9qQe5xS5uy0ihVHTpFlh
	 L1z9YSqioA2awV6/M3itRTBLUS9L3W059zm7PHUrioksqHipBC9OuAYDDH054rWmitBdi
	 11Tv4n+cxoTiu4SLjEWgXvSwqszE1NLLjLlKtmomUAPAGupTL1HFtCdlNxGRHeeXekTXj
	 WPQVQWKP4vBpu1boNs1YVUxUYJTmddvR1WNcN8Y0/HmYXmcRTcl4YEIxQ+N4xG6dR5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNTwUmp8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21CD7606A320;
	Tue,  1 Dec 2026 18:37:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNTwUmp8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2046A1F00897;
	Tue,  1 Dec 2026 18:37:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796150247;
	bh=JVbXA0Gs3JE/YlD6WODwXtvQdKHQ8g9u9V1MjvA3NgE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZNTwUmp8gB2f5a8aFD6DYqTTY/GOjmBKAMIJvYsHJdSFCbmU2Tc3AZsLfzWKGhFLs
	 PSc4EjMIelmIoIa9jyha87FXyFlmypMoXixikoFe14WnvSTHr0iWwo/wEXO4op7hWS
	 Z8Mr4v0VbZXTDbez7UJwBO473MneMCD60PRxYJmf0TDyEKelo+bNp5pI4bw+MCYj/U
	 tPjzjUyCVs99LLaVw0HFSBR/aM8xxVVfNKSNm0xqgH+rP9KSC1M0Es0ypOkZF0vSNu
	 cvT8e+5hHu0dz+0P5NOCV9PvGqNJllZ/OboOFgZO+kRmLlNKEkByqT5bTBF1mj1zzy
	 zE+xJU0ovEg3Q==
From: Leon Romanovsky <leon@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Cc: linux-rdma@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH rdma-next v2 5/5] RDMA: Require full panic output in bug-fix commit messages
Date: Tue,  1 Dec 2026 20:37:00 +0200
Message-ID: <20261201-b4-rdma-maintainer-profile-split-v2-5-4a2e9b5ee349@nvidia.com>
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

A claim that a bug causes a kernel panic needs diagnostic evidence so
reviewers can assess the reported failure.

Require the full kernel panic output in the commit message whenever a
fix makes that claim. Summaries, excerpts and external links do not
satisfy this requirement.

Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 Documentation/infiniband/maintainer-profile.rst | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/infiniband/maintainer-profile.rst b/Documentation/infiniband/maintainer-profile.rst
index eef8d690c7f4..4808be01538a 100644
--- a/Documentation/infiniband/maintainer-profile.rst
+++ b/Documentation/infiniband/maintainer-profile.rst
@@ -37,6 +37,10 @@ Every bug fix must include a ``Fixes:`` tag identifying the commit that
 introduced the bug.  This requirement applies regardless of the target
 branch.
 
+When claiming that a bug causes a kernel panic, include the full kernel
+panic output in the commit message.  A summary, an excerpt or a link to
+the output is not sufficient.
+
 Stable fixes
 ------------
 

-- 
2.56.1


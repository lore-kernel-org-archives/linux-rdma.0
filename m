Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051222;
	b=0ksQaljCJNE1ZxQV58Ew8BLKZQDRvzEtB9Mz/TjteN+tk7ka34wQwHOVJNhIfef1KQP1
	 yUIYlQ81U1fmzhhZwnn4usResBiMdvmgWqeMbjuoQh9JECzqZBgQWvly8DzCi/k2+KXsi
	 ErdfXK2xhx1Jf5LzzYQXIooUoPtvfrBs5eJ811c6USX8rGPZoxji90nwUDUCSpAmQbIu0
	 ZYq1lNqWA/Ksp10I3O6iVJwJtZMH7P3qJzbajKRK2E8KQ5xy7B5dMmRskJcbm0PyOckaT
	 8AKX9Wbt5JCuM9TsJmnzLiqrKVWYmfNX2N0YsCuPO4awXwiLn+txnO3kpiIgCXvAY8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051222;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=Qn+uUy0xrP0wruiG0z9yXEtfQtAs/UB+1N/W2HBx1Gg=;
	b=owavKNYqhLnMr/kkkDLLWglihxQjV0GgGBPv2L0CKMwFBDTpO/tw0S/5laJkGbk21ZzV
	 R98avPjbyfXMBWfgrMQmG2ps2dn2hBTcSaIAH7rVCluxi3uSXxi9Q/x2ikK7W0Mppod/Y
	 dz6L7a49CBGLowefX7kekN/wAqdYxZsIMtg1TcHH+7zniFyYce7rW0TxFDjxXPDLwZxp1
	 c4tUdzdVtfgSSP1bd3s+zLsz/KruDD8c4TsvTOg4BU4vLdGWneGpqKrWdwJcL6DowPmCa
	 w1sM4R1sFv4aqp/7r8ovX/kSZwbU9QjnYlwjLWqDiQJJIO+CGsDtUZ8B1AghTuRZnlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N/qCKXWa";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F22BD606A320;
	Mon, 30 Nov 2026 15:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N/qCKXWa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E96221F00926;
	Mon, 30 Nov 2026 15:07:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051221;
	bh=Qn+uUy0xrP0wruiG0z9yXEtfQtAs/UB+1N/W2HBx1Gg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N/qCKXWamR8dwFAHBRqICMKx9IioPUMZgfeeuqrKSbv5GZ8VtzRQkKOLptYzcsH5V
	 yoZycfv7JSgNIb5dL37vHpc1nVDg17t15vpWmaj8qpFIHq4msmn722nAoNj/kKIKA5
	 GZAYuRGjbXWbhX64K3rk5h/hapywYN19HmSiLrFqr3FmtWbTpkLZQKojJh2XOz7Bwo
	 d65sd1KpOwNX1Q8yBGWI36oYzWCjG08NFgVo8ATPHyaWbo3VHkNT0MqVnJ3+hMLZH6
	 uCe/fNDO8tEE2QJ555+9QMtI0w+3e2bBuzdZvDeoK1x0NbSUtnnJxM0BFLPgbeS9xy
	 0NxrA/OjenIZg==
From: Leon Romanovsky <leon@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Cc: linux-rdma@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH rdma-next 5/5] RDMA: Require full panic output in bug-fix commit messages
Date: Mon, 30 Nov 2026 17:06:35 +0200
Message-ID: <20261130-b4-rdma-maintainer-profile-split-v1-5-73818fc6eeb9@nvidia.com>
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
index 16f2f3456e94..cb5aa7cb30b2 100644
--- a/Documentation/infiniband/maintainer-profile.rst
+++ b/Documentation/infiniband/maintainer-profile.rst
@@ -35,6 +35,10 @@ Every bug fix, must include a ``Fixes:`` tag identifying the commit that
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


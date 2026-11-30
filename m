Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051218;
	b=QLgQm9bYCP82+7bWCt48ILZ/eFYJXr3JqWopxegPVom6gIodihlA73TcPG7kwO/1kNm4
	 naZfVVN39WPosnxYDcO/I1qDqWwwhlWinfDdnpXNKY4moEwDjZxguOZ0VGbo7UDIhno1j
	 BIPvizrb0CtDBplI0k/bQIwEr5abgB04Qw6g4+nKpyR15XKNG2ctXDHQzDywv199JIYrg
	 3gUCfCUOF/RSCoQLZbp0AlnTluz8oV13U4cDJwcT4VIM2+9VyG4h1jTvhzy5s1Utuuuj2
	 OBmZlwwTJ5WssYYN8tEbQfyqzbff1pmFwaoQz3RXECsmIZQv90IfU6BVUA8aPaNCfvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051218;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=1tY+XD+/hspXbTGaBrK/Zk72/PhS/+NVjg9dtiA1+2Q=;
	b=ELSqfFB1qLG3vCNFY4wuSoImz1PeKApasMKQ/eOChJrkXV+WViwtT0ykgm64ty/q2fFt
	 xL9ydsgai+ItQe//e325W44gtObtQnqtdulxwU7vGdheC1bJLGJUE8D7YL0g0wyElWg8G
	 zubk1oeP9/gf6xtPgnH3rRNRvWsuRBj6whpIXcBY65D6NbffsY+8/0J/K8mvQI0XXlo8G
	 oyxyyzRfdLLqjkuNtmHN3UmWOPMoUIX17frpdas43pQDmmRbWNScvtkKnHmyLRykeH9gO
	 b93URh1nZNlRN8mIPhBu6ctmRINK+WkRdH7Wurj2Rz4+J0F5ULYH83sjTEJMWOwMqPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GoADG0PG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9284C606A32A;
	Mon, 30 Nov 2026 15:06:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GoADG0PG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 769A21F000C1;
	Mon, 30 Nov 2026 15:06:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051218;
	bh=1tY+XD+/hspXbTGaBrK/Zk72/PhS/+NVjg9dtiA1+2Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GoADG0PGIw6gl4w0NhnKoIMiyxRg6oiEJYXRG0/Br1d46suRLx1vLfFhdGwWWR9kq
	 N2ktbfuoslmY9mPzkVzTaXFw14bjZl/BnwWFffuZrcaU2gbOD4S2c/4SUvEPozqjgG
	 GbxEZlxZmAGUlZaKPYpSg5BtISiYURLuBY/eepo7fiOPWa0rxK2chYN4jj/otqV1aq
	 Stcd2vyhp3+62y4vz57jA6XnJ0bcBTP86lP/l5+40mScUt0pZxp4RWSvcb6kTzJJmV
	 c/oj33yowE21iIpQyt7DEbr+D4agH4eEFez5Ps1W0g+f2/RrpEqrE1615dSI/np2wJ
	 oOodzxaB3DyDA==
From: Leon Romanovsky <leon@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Cc: linux-rdma@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH rdma-next 4/5] RDMA: Document release-cycle rules for bug fixes
Date: Mon, 30 Nov 2026 17:06:34 +0200
Message-ID: <20261130-b4-rdma-maintainer-profile-split-v1-4-73818fc6eeb9@nvidia.com>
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

The fixes eligible for the current release narrow as the cycle advances.
Contributors also need to identify the origin of every bug.

Document the -rc4 cutoff for for-rc submissions and require Fixes tags
on all bug fixes. Complete the branch-prefix guidance alongside these
submission rules.

Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 Documentation/infiniband/maintainer-profile.rst | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/Documentation/infiniband/maintainer-profile.rst b/Documentation/infiniband/maintainer-profile.rst
index ea47be5cc51c..16f2f3456e94 100644
--- a/Documentation/infiniband/maintainer-profile.rst
+++ b/Documentation/infiniband/maintainer-profile.rst
@@ -21,6 +21,19 @@ Its branches represent different stages of patch acceptance:
 
 Base new development on ``for-next`` and fixes for the current release on
 ``for-rc``.  Indicate the intended target with the ``rdma-next`` or
+``rdma-rc`` subject prefix, respectively.
+
+Bug fixes
+---------
+
+Before -rc4 is released, almost all bug fixes should target ``for-rc``.
+From -rc4 onward, only fixes for build failures or user-triggerable kernel
+panics are eligible for ``for-rc``.  RXE and SIW fixes togther with other
+fixes send to ``for-next``.
+
+Every bug fix, must include a ``Fixes:`` tag identifying the commit that
+introduced the bug.  This requirement applies regardless of the target
+branch.
 
 Stable fixes
 ------------

-- 
2.56.1


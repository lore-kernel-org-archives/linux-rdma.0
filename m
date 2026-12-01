Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150232;
	b=bH0Bs2mWhODfClKjvopDy5Ez5uPDI8dZwq8yAoGpSVTlCH+tRwtXHgbg7jI3pm+T7XL9
	 kHno23YEKlh1x5p0bCx9czREt1CNclGSAiUahZQXqdg+Uw6sjHsVZHuO+hPwtjDJKjPEv
	 lvkVkFcNj4s5b5xp5y54gF3UizMF1Ak4zHR+a4dkPoJsHabWySyeKEwLtEqP1P1+bHT7z
	 Q3t7TNl0Je1yDA4Nu+BZkemenuWuD/wXAf489O2aOouSpXpUKgk7Tkd5eAkbSiZZuf4cd
	 q2RIfuWztyEN6Ean255+dXGOZTno1nPALGmjdStm2ZVmDMxer16E+wA8vCtUTCgi6JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150232;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:X-Change-ID:X-Mailer:
	 Content-Transfer-Encoding;
	bh=5M52prDjJECmVZwEob8D4U9el7T2OlmJJvLlYvj9+MU=;
	b=WDHnYotAeqTR3ttLaMkWxnVAZl/ZgFF0+LppDHbwH5eVQYjcqYwPJ7YY3FHYAwp3c5FF
	 CPk6wBNpDN4gYUACUChgnFAqXBRIBv1p+0392cOBxc7cIAKXTVRPXNKWOQGuYMJOcS+X5
	 lhQK2BxglRYDGwlNI3Itfw2SBb9+EtVdhF9plrQCuKqesVZ08qFsBQwUjW6QrrSns9MfE
	 KkzJRndIhgzaOU6j1phL6r/2S/aGdH1SkTrecjOrvA7lIVJM+zuUjATob5rmGWPtoYRI1
	 NklCjyaEg+bTdRgXr9UnrraFWFnL/sf1A9AGqIYm5OyBChSQZ1vjQ8t7lSZ7vavOicA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WoIqfQdy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2119A606A320;
	Tue,  1 Dec 2026 18:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WoIqfQdy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB6711F0089A;
	Tue,  1 Dec 2026 18:37:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796150231;
	bh=5M52prDjJECmVZwEob8D4U9el7T2OlmJJvLlYvj9+MU=;
	h=From:To:Cc:Subject:Date;
	b=WoIqfQdyPTd55e+0AC05xBya6jIJTMM49UPKa3txc5dpYv576vLwnw9AYzgq//4Kb
	 CouEXe2+EDAnG5AVe2qhzz9SXpIizHwXf8RFlyolz2qCCL14zQF5XensUgv84CPcFX
	 lY68CW01pSiHaW/4rwuWEdD1uGwCymWI08a9HL+bcXOeR6JVVzx3ikQQM2ZUrg0aZ3
	 ilP2EL3ruoQDrkfB0YLcrxBtzpBP+XXbRWJyGItImwijDd21la2lYuushzSA3mG/a7
	 aDqDrIT8knOhzEsEVPURkT+NHgMoNVXBVyWtaz8tRwJ5OlHTfuZMcdvAIrbVryyYO1
	 XLzzjMVuSmO2g==
From: Leon Romanovsky <leon@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Cc: linux-rdma@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH rdma-next v2 0/5] RDMA: Document maintainer workflow and bug-fix policies
Date: Tue,  1 Dec 2026 20:36:55 +0200
Message-ID: <20261201-b4-rdma-maintainer-profile-split-v2-0-4a2e9b5ee349@nvidia.com>
X-Mailer: git-send-email 2.56.1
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
X-Change-ID: 20261130-b4-rdma-maintainer-profile-split-63d83e817e39
X-Mailer: b4 0.17-dev-d2b70
Content-Transfer-Encoding: 8bit

RDMA contributors need a single reference for the branch workflow and
subsystem policies on stable fixes and software RDMA devices.

Add a maintainer profile describing the development branches, stable
fix requirements, and SIW and RXE reporting policy. Document the -rc4
cutoff for current-release fixes and require Fixes tags on every bug fix.
Require full kernel panic output in commit messages that claim a panic.

Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
Changes in v2:
- Preserve the branch-prefix sentence in patch 2 and drop its restoration
  from patch 4.
- Clarify that fixes specific to RXE and SIW target for-next throughout the
  release cycle, and correct the grammar in the bug-fix policy.
- Update patch 4's commit message to match its changes.
- Link to v1: https://patch.msgid.link/20261130-b4-rdma-maintainer-profile-split-v1-0-73818fc6eeb9@nvidia.com

---
Leon Romanovsky (5):
      RDMA: Add a maintainer profile and document branch workflow
      RDMA: Document requirements for stable fixes
      RDMA: Document SIW and RXE reporting policy
      RDMA: Document release-cycle rules for bug fixes
      RDMA: Require full panic output in bug-fix commit messages

 Documentation/infiniband/index.rst              |  1 +
 Documentation/infiniband/maintainer-profile.rst | 67 +++++++++++++++++++++++++
 MAINTAINERS                                     |  1 +
 3 files changed, 69 insertions(+)
---
base-commit: a8671ee9bde18105775c2307bc71b0933bd24ed4
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/rdma/rdma.git for-next
change-id: 20261130-b4-rdma-maintainer-profile-split-63d83e817e39

Best regards,
--  
Leon Romanovsky <leonro@nvidia.com>


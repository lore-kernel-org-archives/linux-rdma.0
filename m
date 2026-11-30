Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051211;
	b=Sl6LuNBcpMfjicyh1H77FJELabLF4LgwfAwn2ojPsaKPFk2lcEbXr9aEHREYTvSwLCuA
	 C/FkdTDY5Hyalq3DBjROyvSFzDoXEpt0ZSjsnx0spNsRMu+K3Wt3Rqna7DP0Bch3/L3/M
	 TdFqQIhLlpT42awIr9J0yL2xK1wOACKNlyuAiOzk8FgtzrB0D9GQand1RH6ri9eCO+u1q
	 lc8Z818LKxq9O6y+cNLsV/reOZT52GroDwKOQROtcL6rDNMTIyvFcSfiK8937oc02X5Y7
	 MEZd4VggS4iqcKIS/EYe1E1JKX29MypSk0A6PTJVm3tY7OcC/lQbi9QFxGgF724gOcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051211;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=OxJAYvHQ76IhU7ZmUgNUELCkYH8GLvq5sUxgozwPuLo=;
	b=PccvW5XQMncGEcmOOdRDnxoZapnSv0KRL89/9CSZnshwlVschqw7lqnnZlQcMpBBdysd
	 w2ZkGPrxbzv38sOVSZOksp3cvtyxL+QNk2+AwwGxjRACUJil0MhgyzdvgNP+TbR486WTi
	 oaxBl2oPjlNjJUwjfJYiolNf527x42k0aXg8MBqg+n8ojcJtA/juHYPWdaq3Iga4jA7DT
	 894wMnAXumkiEnLMyMbGRKPoB8LRECfU0uT2FF+5x5qJ7vrTpGwsAJjWJ13o7wa0/IB52
	 ZM9cRkt7eWThh5dKKEYWcDaxPUMaDv5YKK4pISLv/pnvt5ToDUbiOidmNIeGEzDOoZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SaMCcVn8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 319CB606A32D;
	Mon, 30 Nov 2026 15:06:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SaMCcVn8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D26E71F00896;
	Mon, 30 Nov 2026 15:06:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051210;
	bh=OxJAYvHQ76IhU7ZmUgNUELCkYH8GLvq5sUxgozwPuLo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SaMCcVn8nm+j56CaV7TDk8D6TJzZ5Bs9ykkuKn3WHmcJUr2e/44IS78vFJfHLuniv
	 3tm4ecXlCa9MiGGoxEO1rnHVW5b/sE4yU39wuBEeyNUVzJQ1v4nXyytS5CAGOsrJrV
	 NZaw7Xzdp6wS0GRd35pKddgARX8PipNRoTbl0mENuElA1eH8Z2EOsCRFt5DIZdMo45
	 EVnybJ+aRE/gq/uJHPy7yNzcCWOsiEQql3ffGhKIkXiBZuMM3YhXnZjU8g+Z9iVnch
	 al0IdrZsgmCcCslQYOACw17HbyTHAExj6bEtwsdjDqYw/0TfhzutV3Rwd31uIpaMQ5
	 Zrjd6KOEi9W5w==
From: Leon Romanovsky <leon@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Cc: linux-rdma@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH rdma-next 2/5] RDMA: Document requirements for stable fixes
Date: Mon, 30 Nov 2026 17:06:32 +0200
Message-ID: <20261130-b4-rdma-maintainer-profile-split-v1-2-73818fc6eeb9@nvidia.com>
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

RDMA stable requests need evidence of a reproduced bug affecting the
UAPI or other user-visible behavior. Inspection alone does not establish
that a suspected problem can be triggered.

Document the reproduction and reporting requirements for stable fixes,
and exclude cleanups and speculative changes from stable requests.

Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 Documentation/infiniband/maintainer-profile.rst | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/Documentation/infiniband/maintainer-profile.rst b/Documentation/infiniband/maintainer-profile.rst
index 13e92e2b06ce..57442ea7f309 100644
--- a/Documentation/infiniband/maintainer-profile.rst
+++ b/Documentation/infiniband/maintainer-profile.rst
@@ -21,4 +21,12 @@ Its branches represent different stages of patch acceptance:
 
 Base new development on ``for-next`` and fixes for the current release on
 ``for-rc``.  Indicate the intended target with the ``rdma-next`` or
-``rdma-rc`` subject prefix, respectively.
+
+Stable fixes
+------------
+
+For RDMA patches, add ``Cc: stable@vger.kernel.org`` only for fixes to
+reproduced bugs that affect the userspace API (UAPI) or have another
+user-visible effect.  In both cases, the bug must be triggerable and have
+been reproduced; a suspected problem found by inspection alone is not
+enough.

-- 
2.56.1


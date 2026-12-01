Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150252;
	b=kp43Cn94lkB06kKkGtI9UilDzmdaotU6Emb7QpOS19e4NZCYNZWIpexets4Xf7hrtRGT
	 eW+rjoxnoHNqcdm9qaoEXMo27p2FMhZ52lFwY2avi6Lg06OpWqTZ+TBzzMhBX1IcMN96w
	 38oAqiw05UXBenh1jccaQ+sl+qsCeyfCsu56xgDRgS5H1iccFp8mft5YlUdM00PXCUboU
	 5AmVHkjyLdoszh73hk9MVJZJhqX0QeaTbxQXDWzo80qOIM1z441cf2/pHTdqzhWZRQ0oO
	 JGccVwgLa5EUgQDXPApyG37i2rEYh7CmZuiE2SYxtAFw3E4qxVDw/vX4xHFoAoIh3Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150252;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=chqHFrl7pPH0NHlrFbiNvZBVRfK8XsQgrxtlo1NIFFU=;
	b=g1LgsGdHso0EYeV7Y0Wr8VVUV5bowIuMubDdx9NR8AnbXizm9tjIbstz8l7PX087vjbZ
	 rdaCuJOz+3/Rwx1kKUYYipDqYAS+Lxf0GVrKlP5jkbQc4odWORoA6J+G9yHYSkkx9Gltq
	 8GP30WvusftnbfPU+AutqnSM+L/f/hAIC8OtABvR/TKzPEvlg+CxWw9CEyLYaEc9RysmY
	 bvCUxlxyMlfhdp0IpKyuQnUGNCqUxJ08wc4qbRZvumu2s4A8fjhwhNoVoiyZmtZAo7SoA
	 Sf0mUAoGjZSGKiGe2jXd4A4zXHszKk4WcwYK717icLAcHf52z0Yq8MsjzYdgiDBVYtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bY4Th5Bt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A00F606A332;
	Tue,  1 Dec 2026 18:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bY4Th5Bt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68D1E1F000C1;
	Tue,  1 Dec 2026 18:37:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796150252;
	bh=chqHFrl7pPH0NHlrFbiNvZBVRfK8XsQgrxtlo1NIFFU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bY4Th5BteuVc52p549Bgm9Xeo3WnuJ90bji6UAyDh1P+iygX9Pz4B/e8o/F2PHa4R
	 JlPixlSQWwYEkQN550LfsXKyN2D55xGSmB9oW0MvGBpK5eNRsZMQvdbwdlOypVF5l4
	 R/YjV9qQPike9B0Qbcl0xDi0W7Rhi2YKMn/RmwJFXZRKW3tIYRvy9IrbF6pil3p+mn
	 yRpsCY0IPwpIS3dIawUJtkYOfLdH+ajf+RAcpyOr3XIQ8wSPW1BcX7V7N66M0VDu6a
	 rUixCN93HpgEO1pW+RtmRuqK4T27lONV+TAdif2huYU5r1FVYVxW8mLuCNBUoRPEj7
	 6ucgymXywAW3w==
From: Leon Romanovsky <leon@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Cc: linux-rdma@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH rdma-next v2 3/5] RDMA: Document SIW and RXE reporting policy
Date: Tue,  1 Dec 2026 20:36:58 +0200
Message-ID: <20261201-b4-rdma-maintainer-profile-split-v2-3-4a2e9b5ee349@nvidia.com>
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

SIW and RXE have a different maintenance scope from hardware RDMA
drivers, which affects where their bugs and fixes should be directed.

Document their role as virtual devices for development and their
exclusion from security reports and stable@ tag.

Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 Documentation/infiniband/maintainer-profile.rst | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/Documentation/infiniband/maintainer-profile.rst b/Documentation/infiniband/maintainer-profile.rst
index febf862e2215..1b566a7bb7cc 100644
--- a/Documentation/infiniband/maintainer-profile.rst
+++ b/Documentation/infiniband/maintainer-profile.rst
@@ -31,3 +31,19 @@ reproduced bugs that affect the userspace API (UAPI) or have another
 user-visible effect.  In both cases, the bug must be triggerable and have
 been reproduced; a suspected problem found by inspection alone is not
 enough.
+
+SIW and RXE
+-----------
+
+Soft iWARP (SIW) and Soft RoCE (RXE) provide virtual RDMA devices for
+development and testing without RDMA hardware.  The RDMA subsystem
+maintains these drivers as testing devices.
+
+Do not target SIW or RXE for reports to security@kernel.org or for
+backports through stable@vger.kernel.org.  Report bugs specific to these
+drivers, and submit their fixes, through the normal RDMA mailing list and
+review process without copying either address.
+
+This policy applies to the SIW and RXE drivers themselves.  Bugs in shared
+RDMA core code discovered using these devices must be assessed for their
+impact on other RDMA devices under the usual stable and security rules.

-- 
2.56.1


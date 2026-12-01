Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150237;
	b=gfjoW5GMrFCp6eqXVRRUOaUaU2JwT/FJL65GzlbJvMhZjaInW7KoTVECxyTG6pLawKp/
	 fJwe36nCBoo4pza54xpIhA5kvVAWq9ccC8HJsZCaaGbfvBEAzSo2KhqQcQ8Oa4C2MxXw2
	 QndGKN03hHd9cSGsx9Npd8y9qATlA5ME9hzXuQDy6OLLcYVMKhvYlH+2brHqpyr4ScE/7
	 mFVHLU5IfWYZnNrsuNeUoRccfNVD/asVu8NxOawghg+Syxfo5tr8hePYB593YOP+66tN6
	 Ox/b+rvM4j2ZeU7AzBJYWKXwvU65ZTkpPvimH7pxtvtr4AUpnsUsn/564vCghROfXRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150237;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=goXVAWhsdvt7tTMu4GGqsROb9fhpO9HpHUOH45bvbkE=;
	b=XJup5CTGLZHhHuBjwRwwiaXf+f9uKaZrgqXu6PAEPBZoepC1tkDbwj2n2c6kN+1Hge9f
	 xeCQfa9BM0zsRctnSTbRDOtPbco1sFIyQ8IEJrITuT2orIaU2YxbezmryMT7HDA88oL6k
	 NAVRrZGb3s7qg4Ek9y+USNDKMv23BSRVdW52AHeaHU9fKNmaJu+Xfxqf+jUjXfOU1NAik
	 fq+1LLgE5LiVVATwsCm12KNEzxwJGVfIvMAvZmyYp8u46sAF2ZkRvoxxKTPS/LeB3hHZF
	 bDxuX4aPwVFItEIk96AeXs9X/CMVW0SOegvRV4XG64Yii8FWuD3irCzFF92ExCW5TwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A97keFKi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F36E0606A31A;
	Tue,  1 Dec 2026 18:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A97keFKi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00FA31F00893;
	Tue,  1 Dec 2026 18:37:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796150235;
	bh=goXVAWhsdvt7tTMu4GGqsROb9fhpO9HpHUOH45bvbkE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A97keFKi4xUaJUFQlnB0kGInqVj22KhIR7YP7CkBNQrwpX2Td6697qRIZRO72hcuS
	 MVGCcZ/B672Gs0zMXd1x5nw41YGEesrUsb23zSaPRiZt8hvsvBnKIl6TxVtS+k9VfB
	 HT255s+oaB7BP9oq/a8lc3evRCubDOA/ijJjxTuRrlJToXu8O6AttiUTEZhGyRv7+z
	 tpfwgP4eu0TwFFrbPfDSoMBejZn4rmI/pyyy92yAzMPl/R9siAvPTuYNMdSp2gXgKY
	 o2OzzQOghfiZhXA4xi0+E2D4ugUx2bdC5hdiyXCztn1tXJBGXAGQf3kku6K2G5Q1VZ
	 jvr/d6anzWAOA==
From: Leon Romanovsky <leon@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Cc: linux-rdma@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH rdma-next v2 2/5] RDMA: Document requirements for stable fixes
Date: Tue,  1 Dec 2026 20:36:57 +0200
Message-ID: <20261201-b4-rdma-maintainer-profile-split-v2-2-4a2e9b5ee349@nvidia.com>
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

RDMA stable requests need evidence of a reproduced bug affecting the
UAPI or other user-visible behavior. Inspection alone does not establish
that a suspected problem can be triggered.

Document the reproduction and reporting requirements for stable fixes,
and exclude cleanups and speculative changes from stable requests.

Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 Documentation/infiniband/maintainer-profile.rst | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/Documentation/infiniband/maintainer-profile.rst b/Documentation/infiniband/maintainer-profile.rst
index 13e92e2b06ce..febf862e2215 100644
--- a/Documentation/infiniband/maintainer-profile.rst
+++ b/Documentation/infiniband/maintainer-profile.rst
@@ -22,3 +22,12 @@ Its branches represent different stages of patch acceptance:
 Base new development on ``for-next`` and fixes for the current release on
 ``for-rc``.  Indicate the intended target with the ``rdma-next`` or
 ``rdma-rc`` subject prefix, respectively.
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


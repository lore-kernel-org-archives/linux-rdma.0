Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385904;
	b=nFf6Nt5PaSfQcql5RjHpS9NGpK2HqE0E71YSA+aJowYlsmtgQrl8hG4NcndB7Y/UtslZ
	 Eiyw5p/cS+tA13H2C/YnNNk6l+4Gcsv4Qm1DacV4tAz2cdJBb2+dmTigCpU93wLmPRm+f
	 ED0+olWgCfVieMQfDrIKPRN3HYRS58fW1y3S7VZbpRHUjawIbrAUVwmttSrCYN8i9KFAk
	 7+bzJbfDr8Z6mwuzXGSlR2JBiipCE9nRzphizKDeTc0GoLBw93A41OyJb5XIb0J3aHRE0
	 iyhyg4IozSvh5IQtwINS9pRMst2Mr46rAn14lklOOtvTGo8Qf0x8GBi95DguCq9XZXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385904;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=U1n/qKzeVyF+hWsoTkInHAlqJ0jsmdIISXEl413GUrw=;
	b=pXf907Iolq+Si+FkreoBfyme/u2Gq/sy8wRzvyp6eTQJUd3NHFK6yJ8i2eQiRmXyQ5xH
	 xg9HpyXLqjomJ2tH5AlgJBTs1TF03LDzwfWK1fNcwTe2q5HN9XP2eDMY9dKVdyRwf6TMl
	 CEkAJfcG3buejDp/PC8X9eYPbBBwkAIQqPBYVIRB3cCaIkgulW8yAK/vVo9aylTTPY05o
	 NebbHQx2GlIIn64X83JlV74K06o8A5OnTF8Iuur0bt4ENTtj8zRl12jikZ/phIKpdl/Rn
	 OXXe+/kzHqv7JDPBaeiK8jJpvm0VgJN5DY0wtJINBXlNggz95c4uGvbEK5agQuBYm+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M9ldIo97;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D6FD606A334
	for <linux-rdma@vger.kernel.org>; Fri,  4 Dec 2026 12:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M9ldIo97
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C8F41F00A07;
	Fri,  4 Dec 2026 12:05:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796385904;
	bh=U1n/qKzeVyF+hWsoTkInHAlqJ0jsmdIISXEl413GUrw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M9ldIo97OtU7gnws2FoawTR/vQshtaWkvYipnZW4TfQLqofZ2mIVhwDsVzbK/5AxI
	 2Rr+WWV4YTvIMqllJRzOQhaGXmC7VfsxRNsan0q6W6RWIKGXYze4g/JqlAtf+HhCG9
	 1s7niYnOmHVmFGH6PKFsI4KwlIq5SpDbT2FruXriILZcbSd3yyM0wjNuVxrVApiHj9
	 Jfa2KCNwY40m9XOMw/vMMdPiHeplPDgCPEZK/udhgP//SUkia5CPV119FfyPa8p8F0
	 2dAdbVXADpRyq7Bt2jibD+EUhkvxrwanZT/EmjzaAcP+/4P3GL8cJ2/A7d5SgPSaJ2
	 I/wVMujOVTPPg==
Message-ID: <sashiko-outbox-249750@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [for-next v5 0/4] RDMA/ionic: Accept CQ, SQ, and RQ rings as
 umem attributes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abhijit Gangurde" <abhijit.gangurde@amd.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261204114943.3530599-1-abhijit.gangurde@amd.com>
References: <20261204114943.3530599-1-abhijit.gangurde@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 12:05:03 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204114943.3530=
599-1-abhijit.gangurde@amd.com

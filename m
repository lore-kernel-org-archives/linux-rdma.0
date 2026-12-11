Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797019161;
	b=1jo0bto/rjZItLdDsEA086rHdhpJaP5F0hd6cUObt7r5mV2JOnA16JUqBmQTWeVoN+or
	 tD5eJ5qRQf/vxIMs2eyHKVaN5DVPOyJoOPYNw1oDTDsSCjt4jnGMraz2Y6mY/yCA7ZuuQ
	 ZjWI3L7g4J8eJrv1VlBjSwdxdOZ9T4Ufb9VANO2Lyy6UOZ5HhmkGKSnyWFaYXrahJirzX
	 mvQnXEr6DCT3ndQiiLeKWcCU61Y3qNjFkyo5vu91nA51upYXuLm/R/So7XGfOW20bcbfJ
	 tta6kOSFsZv7CDP55+g4Heui/HgJvse4ooQmuZSlj4394bvf8DwAYWd2i4F/KqkB5PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019161;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YrT0ZjtJ4Mq2NOh3bFq1SItbHtMTNJgCgSupH9rYUJ4=;
	b=C3T8oQUShlpMXHxjNgo703QpnB+SLE3dgwyGKaldaALXHsKCC3ntFGmQafX9jJlcJnnY
	 v/tHh1myHR72USi1i2vAOLu3TVGPeV9ZTBx2bvyrMatowps+xnPpe+TFr+X0Ft2bjySRi
	 jf9brxXnsLl2cagnG5xeNEgJqZy8eNS6tjRBXS+ozWmQKxauxxIbGE3LJy+IYJnhaVJAo
	 JFelptTlyR4rlSKsG1QnAU/u/1VSA9O+pduUUf/Qo8/Pz3Wp41R+mCHjwr5H6OVsm+Gql
	 loJdoa0jnUxPhCycSoIq51IC6dd6awpOM2uFnnnBnKSYIAKtQjduEjoOWQ3959NFwbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i0jHXxiJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 689A3606A32F
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 19:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i0jHXxiJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E31A01F01564;
	Fri, 11 Dec 2026 19:59:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797019161;
	bh=YrT0ZjtJ4Mq2NOh3bFq1SItbHtMTNJgCgSupH9rYUJ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i0jHXxiJ+NqlN3dLsbAis/obqY0FlE7rSaHNN5ON+TGSFLCMa3FJPQsYRY1Cw2wDR
	 c1iJg7bzzIyOi8M3UF+np36kOG/sBDz85AANQSh8eJM0tTujcYIgbG1P7JNsucU1Ak
	 wDI0sPxEwHAV1vvCip11WREooLuttsPtVxnGULpMfbwjU+HSkawm3Zk4wTka8feA9L
	 btxlJyQ1HwBoYFgvsun21UCNwZyFb8o4ZwnH2XI8QW7jrGgehsbB3NPIlxdchTt/wN
	 doyM69RIBr10nEbK0mTiUkvobch5U5qZzu+Jp7DL6Y8lT4umueEjmbGv/qSSm7TeCG
	 0yunsdLW7X8Cg==
Message-ID: <sashiko-outbox-264485@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next V6 RESEND 0/7] net/mlx5e: Add support for
 HW-GRO to PSP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261210195717.2766996-1-tariqt@nvidia.com>
References: <20261210195717.2766996-1-tariqt@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 19:59:20 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1-4 and 6: no issues found.
- Patch 5 ("selftests: drv-net: psp: Extract shared helpers into..."): 1
  potential issue (1 Low)
- Patch 7 ("selftests: drv-net: Add PSP HW-GRO conformance tests"): 4
  potential issues (2 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 5 and 7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210195717.2766=
996-1-tariqt@nvidia.com

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008880;
	b=ql8BlmymsDFA0MiSxmckGZlhLbjnFYTLOsdxj8VSPG/pIEygBfktZT+qBFh/4WNuvQ21
	 0MEuNmM+3d1wXiljsV1nrasg08WI2Kv3KD3Mji1eN27JxTX4xO0UtutkBqWdik1ZT4XNg
	 SSylkznd0utHtU9UV8SbxEdn3Vw254tg1cq67iVxffcoyvyrMf66KXru1EKkRpSWeGee0
	 x9BUqAyq8Ysz2R7S5pPBX9eJuzV2VoVcSgDQhzRNGl1VeTgFSNn18DBhu+gssoA8K2x/v
	 qnSUFCrJ/MU9/ZNHJdSadDZ/NmUf3nxJB5s9csptnqp0K/DZMoRLp4VPbPpCPythGdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008880;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=wGX82z2nuwxZmD7ckRUwepe7r8/Phb0cGjVD06fZn4Y=;
	b=Eu4OJ03RMKdQ1MBZtaYlRkZSGihIi3j63KS4RZ+HHH59Ug9CA+fZuGRL3UZkKZ755eNE
	 rkWdpqKXHe5Rd/Enux3Du/aHkU0qcBJqlxmGR2lh+qrJNmzIyz58iEa9kRY0FaFA1Djrq
	 GmEuGT540pLOgqINoYkYP/msp2Xqb/rTYloxzFGxz+M1yuWUOQw41WZwwFdjTfd/+lz7k
	 YLSRQIyHoM6BSmQdRaCWzJaRMe4CANBhA3c5oYout3ZSfucYmkTqrVqNKqUc0BCKbxXbe
	 aRe/HKnJXWhMzj+lq2cNmzfFv3GSCKkEBCpa85JyQpqpGE2LrQ3ab5K5qpOCeC8mL9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jN/cnScF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1654606A327
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 03:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jN/cnScF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 635491F000C1;
	Mon, 30 Nov 2026 03:21:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796008880;
	bh=wGX82z2nuwxZmD7ckRUwepe7r8/Phb0cGjVD06fZn4Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jN/cnScF7tgnG2VLiFUoisKss2/aYspOXjqUeTWxxdfwXJldY3YPzDPGFUoztRufz
	 L+xJKJb4XXKyF5AvOCC9e18QWOF1PoUtmQBouRqICYnKWFwqINRveVDNtlWWbY0K/0
	 Q7mIX90HvNpRySjXvKehMCW3IDqqpahV70UCM1u2CmqfKRjgaBEtq+9oTB6zzUwmiQ
	 2N/oZsl84hdmcKr30BrIwZzNHsh6EH/5Ql2bt1sm0E5InuCoW/G+a0LkSR1jzzgJgo
	 olo0N7JUZfsX2GVs8mXVlgeu2iGlMRNko1Y1ePi/gU5f0w5OBMNmS3UJkTZMjmAwCh
	 AGnjt6Twup4Eg==
Message-ID: <sashiko-outbox-240305@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/mlx4: fix missing error code in SR-IOV
 validation
Reply-To: sashiko-reviews@lists.linux.dev
To: mdshahid03@gmail.com
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261130031453.15554-1-mdshahid03@gmail.com>
References: <20261130031453.15554-1-mdshahid03@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 03:21:19 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

> From: Mohammad Shahid <mdshahid03@gmail.com>
>=20
> Set err to -EINVAL when SRIOV_VALID_STATE() fails in the
> non-SYS_EQS path of mlx4_load_one()
>=20
> Otherwise, mlx4_load_one() may return success even though
> SR-IOV initialization failed.
>=20
> Fixes: 7ae0e400cd93 ("net/mlx4_core: Flexible (asymmetric) allocation of =
EQs and MSI-X vectors for PF/VFs")
> Signed-off-by: Mohammad Shahid <mdshahid03@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130031453.1555=
4-1-mdshahid03@gmail.com?part=3D1

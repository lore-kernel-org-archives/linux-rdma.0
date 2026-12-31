Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798752883;
	b=vADcgpzOrU4f7oo1WrL278cNC3Y30booUAA76wMakU+8J8weHXLuVJW6M0UoLktHaKJI
	 eMB/HtWY3srfuGFudzd59+dpsgA+UPo1jXoVOWXCYEkC/WP5rFXCFyDoIFCkLPFK/+L6t
	 GKWd5/Pe7yR6bm3FFpY/BkYUlb1b9nzQ0Wp40aLhSaxwh1y3/xZJ0R2Sm0cwwdeAnYcJJ
	 LDs1jpmKyLYjuSG5UuJy7Rvw54HdgZglCYZKh1/lEx8T7y/iVpoewfmc1FKZ0fcHPNbo5
	 zSfvtzy/s+WqtrZgfe/fKB2JRycLa0gTcSOZOVWYh87W8LoCMS07tU33BkXCnG5NuLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798752883;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hkyziB6uxFAyt/wn6nbWBnoaMXqOkiR4/fDVYY/c5ZA=;
	b=GbfW2s3EhqAazZuN4LgqH2/fhzIv2OAEH3gV6gsFm6TWsQ1gjcPmLLQ5ZuNaiN1mpNlo
	 pgLeDHS62nrzRD0TuBKPZB9WZ7s1GdOirDg7gqQQGdIUt+9v/CGH2UHV476BKgatfZOA9
	 QlsETsDPYCjuvrR7wyB7yW2abl3QX/paJns4NskgNJah+upKFd14maukORh4JWvYDcHx8
	 SUZmGSBtkNH2jffRPsQYzqhqSJnTf/wDcIhU3XsBER53ZAkvQEaaQWvNRD6V3315GXpxd
	 nZt4K4BV3dvPE6gnhFbWT2eVAIRkQo1/Nd2woUJxuMSU2QrW/dn7uYWW/7SI+EMBrdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwiB2NLC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BCF2606A685
	for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 21:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwiB2NLC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11C6C1F000C4;
	Thu, 31 Dec 2026 21:34:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798752883;
	bh=hkyziB6uxFAyt/wn6nbWBnoaMXqOkiR4/fDVYY/c5ZA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IwiB2NLCg7K78Q+6JoMfBMWRaY5GnUmohmg+bdl0hF1rC35hRi9AKWChNttPTB1KF
	 Bdo81ZAxcgsO3IgtQnwARviDvBTyJHV0+Cc3DZRDOGETqk1GWnJFI6abc2XzrGOPeT
	 +uTqlLKv/1H0mNANbzzaCYWALWRDivNjUFu1CVcLVAcEqn3d7YFLOFKRHCp/MM1HsX
	 S9DU7CZWzRTpGMHYD754Bv1a6410aVPm9FkpyCMu08RFMLHv0ppaJDmt2eagy9DrlN
	 OtSTCrUiwryc8YEyzLzHonvWJIlOlz4wHOVqLOBh1/FeCCcV/T1oB5zRdUEqonZ3P5
	 WLq61cL3rUswA==
Message-ID: <sashiko-outbox-294281@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net V3 0/3] devlink: Shared devlink locking fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261230213327.2076142-1-tariqt@nvidia.com>
References: <20261230213327.2076142-1-tariqt@nvidia.com>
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
Date: Thu, 31 Dec 2026 21:34:42 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("net/mlx5: qos: Make locking consistent with devlink_..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230213327.2076=
142-1-tariqt@nvidia.com

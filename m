Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762324;
	b=yrbysCfN+86x66/VrjS9X9RM16MXLc7Dn7+d7TJhyix4Kxo8/CefdOa3kLSZHOVC6zVo
	 5e5ru05gms21Ih2IG2/zHsdSidZ2NrxdwrdOhRxVZEZSF7uSbliPNfOHhrrPq0jOf47l4
	 SeuYiM3zkdMt9f+VinBmD4yYD3WeswncZBzYlaXa6DVfieZkh0wEOZM1nNLuG4t1Va8Rb
	 fcwr0sX24dkHLe0WNziS/w3nOGdlB+ycI64xAykEgLWXIy4cb0UCXAlRAF2KERglsDCP7
	 6DRl6653i69YIVaHCTLuG6I0xAmMgs39uRjUIAcwZMuYtUc+IQaz9Z+WXHGrVlhqiAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762324;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZnUQwjmNyfXu66pZkHce17EM/WoG8BCQTSfFND7cFpU=;
	b=3pv6CO/W3SwbFbhoNNys5IgdikiCc71lmHWCn17LSA2JidY5ryrOI7cN91qF/1TJv2ca
	 vEHDhvjRsKI9RNlv25PpCV5EfFO8apb3eqArtcfRvgFBstb7VK2RlyQDqJDzHmeDYqgoG
	 o8UeCZHEbvbhu//8KJGJOI652XRBnYpk8ruersyFsYA3dVBAs/1MR4Sv4D1atpRmr9Z32
	 UVbt7HD4i9VQNNWxi2plje8nS0mHXnNS0E7MF8UYceeHA5JK8AxyWZX+/+XMGvYqVUkSX
	 nZpL+YkpOhbU8m9UixcZHOni2/cXWXWhiaMjgD3aSGKHrmsLl0+JiOLOPY/DSVBim1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6hK11lp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92942606A31D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 20:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6hK11lp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BE161F00A1A;
	Tue,  8 Dec 2026 20:38:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762324;
	bh=ZnUQwjmNyfXu66pZkHce17EM/WoG8BCQTSfFND7cFpU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T6hK11lpZLwzDzPNu1p6t5bSbrtL+yEEWyehyFBVJhYsWD5PbZTTGJndPtx+5dIzA
	 vJrpCvh/Qsjt1rToMGrhsF3LPtzc3qI9rNl1bCpT1xCqngtXf2wsGaEqg6qT3GKxag
	 SIeHE7u7n59O2qKHc6+Fl6esk2W5I+fE4q6pFxWyBJ1l7ECGYQUsFcbTKl595K9Drd
	 CKyITxCYYsOOtdaT9ncu9x8BKMfaYPJ1saXCMAjQjxjdH2kKroA6QhekKyVfP2kCEW
	 YGwJXK3n1CqOtr4Ihn9NQwjC7sAxilGxOkdJ/tt4lOFR+RTk39J2Zk4WbzWs4a1v8c
	 Mil9p9lLqOJlA==
Message-ID: <sashiko-outbox-257439@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next V5 0/7] net/mlx5e: Add support for HW-GRO to
 PSP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261207203614.1309090-1-tariqt@nvidia.com>
References: <20261207203614.1309090-1-tariqt@nvidia.com>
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
Date: Tue, 08 Dec 2026 20:38:43 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("net/mlx5e: SHAMPO: Flush session on PSP mismatch"): 1
  potential issue (1 Critical)
- Patch 4 ("net/mlx5e: psp: Decapsulate RX PSP packets in HW"): 1
  potential issue (1 Low)
- Patch 5 ("selftests: drv-net: psp: Extract shared helpers into..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 6 ("selftests: net: gro: Add PSP encapsulation and encry..."): 1
  potential issue (1 Low)
- Patch 7 ("selftests: drv-net: Add PSP HW GRO conformance tests"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 3-7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207203614.1309=
090-1-tariqt@nvidia.com

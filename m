Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060668;
	b=d3USQJ8hmPJ5cTd8LWKW375rCNfA9Ep3+p766R2PTnzbbMhZ3esyNOJYrANP1y27FGpi
	 68N0Z7iccGmE7nkcjSDWV9d27Zn/20V8WHtxwhSSy2o3kA1gT3Je7SjJZKWIQLnm2FeC7
	 /HxxrpVJnaZSB5TNujhjOqg1wRWx9WlSNOnMEcGv+KHYFt3E4dxtO/fbD8qEhTYNnNiJw
	 hXhoV5yPb8ndBL6cWyAVCtuckm1/sKRzbIYnC7TjATXHzxPVbM9+XvH9l57WQuxQM9g3L
	 JOFaG6pkFfpPJg731HCuq1EaulRS38YBmsE7ri1yTcRFX0wSzLy4/jT+p+6W9xz83ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060668;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=6X92lDDJlvZ3yF3caRl7ODMXIwxHdlYxKUmF5o3Idqg=;
	b=WlGmAnzv9CnUyVA5iiC3FQnmHuunzfP71NtRp8ky4jdszoSQmim8HsDDdiQmNjwz6FuZ
	 8mwsQd/NOE68JEZj3Yu2JUJdakbaOtNOF6lpHERQCV1irf1J986x0TA33HQwogVm3dqjI
	 TjKECQUX9lUX3HJ2xpT5RkeS332nFQnXCwde5xgE2EjT/c5ohe2UOgXPrKnPT6VaD78+Z
	 Vi5NObUmKvpBJ07rW12nzaJvNaCoF1PqJj00pI9YT0gUDweDYTQMfhVVi8QC0wi0dUAo2
	 NthSswTjH3BAu4zqBkF6TViR2lmNtCc5r7i34SYOh3T4AmhfgOEpJWz5ndieIfYtWEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=br5w94Pb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8690E606A32F
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 17:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=br5w94Pb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CBF71F00897;
	Mon, 30 Nov 2026 17:44:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796060668;
	bh=6X92lDDJlvZ3yF3caRl7ODMXIwxHdlYxKUmF5o3Idqg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=br5w94PbbwIopI6fvXOOzWvE/5d4tpRLo8FcaCDnyi4ufVfqX5IS3s4ERziEm+C02
	 MQ6SkWk5FYUoiawy/DVWqe9RhFCR6uK3573MMFHZrRdKfOuhsA+ewQjQhDd6B7SeGl
	 tdrtSLwgBlPdTnHL0ADFuasTDzygX4+thuZUMk5VwEAO63WRYaZnqCvXbw0+AzKPNK
	 +9BeqmHD6ukhgVq61FEmZz2Pcqit7KgOYv9q+alt5qAyn0XglNDMTE1OtRUgj69kKG
	 ZGB0dWNZBvud9HmMNRPMK1XSmsuDnyT111y+Wp8GUSB8VCFtHCfhva1ZO6KGSiCFAc
	 zqV3bnRwuGUNw==
Message-ID: <sashiko-outbox-241730@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V3 rdma-next 00/21] mlx5: Adversarial mode for
 confidential computing guests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yishai Hadas" <yishaih@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261129174146.34295-1-yishaih@nvidia.com>
References: <20261129174146.34295-1-yishaih@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 17:44:27 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 21-patch series:

- Patches 1-3, 5, and 7-21: no issues found.
- Patch 4 ("net/mlx5: Catch too low max number of EQs"): 1 potential
  issue (1 High)
- Patch 6 ("RDMA/mlx5: Reject QP transport types not enabled by..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 4 and 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129174146.3429=
5-1-yishaih@nvidia.com

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588608;
	b=nZ5xeA4HlqDRM2DReOh6HhIuTG9vfpH4VZma0VK8sPcbNbCYWV8Jf4QHbveBOMM/PK4W
	 KtzjtBX27UeRUlshHdwjUl983gxCwNihPj84S4RFcaWjzLVI5cddjUml7wGiN11Q/XfN8
	 LeLeDhx6c5pw96vDXj3FMnRfteC0mNreOe7lpzqU61J5/WarhmYMWljZaSofmPS/BMqbz
	 wSHMYZ600tCV4W8dJElZRQ3xKtfnJtZVTkhdu7UX1vL/O59F7H7zo3VngTeKXheSe/dg/
	 eYBxBrncyEwIyjBIoqHGBZRlVThrWPaUiRBPyY3ec5n4P0Huy0u0GJEQ4AyHlkSQing==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588608;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mso9a6kYy4ouUh2sJZfU+8Dp5Wr1vQsLrhLuBYVYBrc=;
	b=3z2i6RwiOoS9x8DPFfaebrhup2poO4hnEwPXszsSV1k58SlplqqPC+yFAitly46lRStk
	 TQxvVpYFmhFF1hcEQK1EHG0UQuJ+H/aDySpeWGZUy2/5Xv0PN28JcG4lETsiFkFW+ZYQU
	 +vXS7vhX0BQgKNbvLuFChmvFScvqg3U+jp6pJQ3PhYwfCy9gkILXgqoYfW7NiSsR4wmli
	 +bWJ/C0eJLVK0Lku4y9p2f/ezLxdfqGQLjyCZlBJnK2N/0NrKBZDKvIguTt7+5nPbI4H5
	 kUWzSHZ/+BmoOAYjXZaeytUF2pCilKbUw3gvmUC+R2PbZ55i07Lw/uinKBJwU8a4k0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LAlvvrWW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E08B606A32D
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 10:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LAlvvrWW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC4B11F000D9;
	Fri, 18 Dec 2026 10:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588607;
	bh=mso9a6kYy4ouUh2sJZfU+8Dp5Wr1vQsLrhLuBYVYBrc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LAlvvrWWfQJBVFw7eVkeBzpbHvm+7FlxWFw4nf6CQu/tkGoE6r5xSvhTmU1IljEyD
	 byPB5NVMpSjXfZ7/6W5weTRmOzKTodHzjpc1KUXlqhKSECAJlirPxD2gorOn8iibar
	 9HpeG0W5B+H1fOb+UiOj0GYaD1SvjlEjTHSQ/8qAZQ97qPF5KDz7SsVgnK9HsCbcfQ
	 SuwwI4FjLZlTqaaHkQCIMxl3W8lQ45Y/P5O3nbc5U22vFRNth3LcUWzfaMtrKoEcIa
	 xZ50DSNS/lcsmBXECFsYz4YHhMrYlQSs8/qgYmGEV10JPNopc38ND57zSuDJmmidAu
	 NnA/5e9jKuwug==
Message-ID: <sashiko-outbox-277269@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v6 0/7] tc flower: tunnel key partitioning for
 RX queue steering
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217100953.1155893-1-acassen@corp.free.fr>
References: <20261217100953.1155893-1-acassen@corp.free.fr>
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
Date: Fri, 18 Dec 2026 10:10:07 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1, 3, 6, and 7: no issues found.
- Patch 2 ("net/mlx5e: TC, offload RX queue mapping in NIC flows"): 1
  potential issue (1 Low)
- Patch 4 ("net/sched: cls_flower: match the GTP-U TEID"): 1 potential
  issue (1 Medium)
- Patch 5 ("selftests: forwarding: tc_flower: test the GTP-U TEI..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 2, 4, and
5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217100953.1155=
893-1-acassen@corp.free.fr

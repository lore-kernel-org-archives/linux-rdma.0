Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892600;
	b=k8+PXmqEfPktnrwvQl8NVx0sHCoSVE3W/ByWbqmQ+kf0Tc33gN//4/46Gx2MudczjIt9
	 Rvmo7ywPOR23UCKZqF/SXfMGba926C075WdibqPs/UolQiHepYijHAh/x1hHFnAA2oKFH
	 C/jV15SEdLHc9ABMPNnTKVAl0m62EMePSTjyhKONESnl3oCLF+znGffqwtnW2AylLNb/Q
	 aBGIjGihEKbKMaDzQAX4cS1ch3qlWz7ZzXzT2vyvdIAa/qt4DzjZVelyQU7mmmW2S6aVr
	 KwW6FpUlubqkNNcNYz1Ii9IhQH63qaWDBQg5uiZjKMX8SdVBeFfpCt+0qbMTJx4zHzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892600;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ljtAZXSd2/t05s5S0GKApxzKn+LHECbQ9ngnvHBZY7g=;
	b=GZ8EW2sDKERSUAGTAgzQumnj0pzP/YeTdwz9uz68jxb9cMazlL1EEPnT5TjIFkkR0lma
	 k7QENqiMu6ai/herGrkUSxknQ0OQOlCXxpEtDMsNjU+hfHeCxPGti4Gpp1/CaRMn41Z15
	 064mbsyW8BaX2U1rlUODDjJ+/M54Jk6JdK+Sc8qU2wQf5qDtEeuHUnBayYaMlDvuv1np0
	 sIaSoPwpz21Gjqo1fAut3qOJ7gGhTcOsLcNuZCzDNXXrqmix84paIHW+fUGfMLdBOUUd8
	 MjgAufzxJjLiFvFZmqarUUAX0H8UtzIwn5a0mD7tdV/o2vX4kv/xGFD3rtRkO2xeI7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CC69EZT3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1107606A31A
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 08:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CC69EZT3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 634431F00936;
	Thu, 10 Dec 2026 08:49:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892599;
	bh=ljtAZXSd2/t05s5S0GKApxzKn+LHECbQ9ngnvHBZY7g=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=CC69EZT3W7eleR3ffqbJDC48yZjiXfpEHubStoBNWQ2v4r8PC/xnHXUADQedzHqC1
	 a6APZSVUr/jCi201jM9E4FeBTfK5/cS/q1zkj1IuzVJzDYS8AOwcLG2nMAYBwu13oD
	 TWcNA2x2HbJgC+Z0t42UlWxMFaz8bYs24jDMEWnI4vWZ1eu7Uzp//dg/l3DKKAYYP4
	 PBvWbYnYlHez23ofhKmrrg4r1qS2OHPDhEs6d8/IOYs20avaicTrMGDl0VkLozOp30
	 k0e2a7pd+1YKW2KHekSoaBfBLhzRhMzU/aYl0i/wtnGHI5Um6xcjIGAvZCPsUGyoHJ
	 Z6VkbEFm0KIwg==
Message-ID: <sashiko-outbox-260576@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/4] RDMA/rtrs-srv: bound what a client can make the
 server read and send
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mar Dominguez" <mar@talkjune.com>, linux-rdma@vger.kernel.org
In-Reply-To: <AeNKJ93rUEoOmlxAbrw4ZjRHl8Zxomz2sPw7@talkjune.com>
References: <AeNKJ93rUEoOmlxAbrw4ZjRHl8Zxomz2sPw7@talkjune.com>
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
Date: Thu, 10 Dec 2026 08:49:59 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("RDMA/rtrs-srv: answer a READ from a copy of its requ..."): 1
  potential issue (1 Medium)
- Patch 4 ("RDMA/rtrs-srv: do not send more than the read data t..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/AeNKJ93rUEoOmlxAbrw=
4ZjRHl8Zxomz2sPw7@talkjune.com

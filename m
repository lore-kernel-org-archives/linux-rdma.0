Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734291;
	b=fvC4+y1nLNeY+/R/enL/sRkXjRgLt7grhZFsH/3tLUB+DZ8RL3B+OMRRtzqFQoyfu3jT
	 KNR7VCO1Qv8T5DjgQSZdSeDFD15/Yv+TwVGcKXB8RKDFrqfdHMK6QCziQqFNaR+B0GYDJ
	 pDcwxwXcQHLWizKiuui0+yzHOXqOwJBBuPDoI7REskG01nlND062S3/bHyOLGHN0U5G9j
	 ipAEpkaXa2Hnbctu+q+mP/PY9hUMvkBeRbupFbGidlgVPjjjmuTeovAR3bIBxZECbXxFX
	 wrvHycNuZ0yhdilfdNvhwzyNOQf4sSMxYM8L0WMWf+UWv//0T8ma2G41+I7xQqmS+6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734291;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3y2BavFu86zNjXa7rXRIbXSjkA7YjKXug4DG1Ka3Do8=;
	b=QZa4VBG3PK6+/90RAAk1mw1DGNOBuE1kQlelcC1n9+MhVcpmwzoyQLlqmB1fbldYvaSd
	 VjLrgPekioHbKVAYllH33sf+nzJECPDzvxDGE8swsQDULztGrFoB9dPafBuhgtX3YFUJD
	 z0Q38y7qlWJ9n2ehu9ncIsuMZq3143R5g3IsmPPd3yEwUDBfiprIjYvEgKfvD3a4RB3j2
	 6EGQeztSf9ZZgqJwlFYC2FPSY7yGf7N2i1gEp5VNVAZhvMVGNS+oF7jKdokNF+gZHdSc5
	 IhIkT7TW94mVCb9L6z+vpc7FTQNPPpwR/gay3nPfL15ikE7UHerMIMjGhJrvcZgfD4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ad3lZdqG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C091606A31A;
	Sun, 20 Dec 2026 02:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ad3lZdqG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 752631F000E4;
	Sun, 20 Dec 2026 02:38:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734290;
	bh=3y2BavFu86zNjXa7rXRIbXSjkA7YjKXug4DG1Ka3Do8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Ad3lZdqGExO0wIeIwultRgZfo4RomBktNLsnTL2eEUFOg+neztON4qpuH3oqP7yeJ
	 yZNcew6dAC6PqYtdoICK2ekCsiUu8uaWO1fZjxip/tbK6jm60grkApYcN2HKKrz/ZG
	 BbMXSzNzULlbibFpTmRT4gdXUJPIu7CaEl193ADll7bXtBnGSkscnzFrB7NDKOT8HP
	 9OmjSRt5vY0M+w73kS2R5Fi5OoX9+lYhgjJMQzn77W0HfFKDIuZnk/O06PioV5Uyv2
	 84qq7sCCc1q7oYYCbOVPk11rMM9tvHIN8dzBvweCQ4bWd+oTTVqc+o9I3q7qCh/uo0
	 S5XiQGoY6Gqqw==
Date: Sat, 19 Dec 2026 18:38:08 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Todd Freed <toddfreed@meta.com>
Cc: <netdev@vger.kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?=
 <bjorn@kernel.org>, Boris Pismenny <borisp@nvidia.com>, Cosmin Ratiu
 <cratiu@nvidia.com>, Daniel Zahka <daniel.zahka@gmail.com>, Donald Hunter
 <donald.hunter@gmail.com>, Dragos Tatulea <dtatulea@nvidia.com>, Eric
 Dumazet <edumazet@kernel.org>, Jamal Hadi Salim <jhs@mojatatu.com>, Jiri
 Pirko <jiri@resnulli.us>, Leon Romanovsky <leon@kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
 <mbloch@nvidia.com>, Paolo Abeni <pabeni@redhat.com>, Pedro Tammela
 <pctammela@mojatatu.com>, Saeed Mahameed <saeedm@nvidia.com>, Simon Horman
 <horms@kernel.org>, Tariq Toukan <tariqt@nvidia.com>, Wei Wang
 <weiwan@google.com>, Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, =?UTF-8?B?QXNiasO4cm4=?= Sloth
 =?UTF-8?B?VMO4bm5lc2Vu?= <ast@fiberby.net>, Qingfang Deng
 <qingfang.deng@linux.dev>, Toke =?UTF-8?B?SMO4aWxhbmQtSsO4cmdlbnNlbg==?=
 <toke@redhat.com>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Matthieu Baerts <matttbe@kernel.org>, David Ahern
 <dsahern@kernel.org>, Jonas =?UTF-8?B?S8O2cHBlbGVy?=
 <j.koeppeler@tu-berlin.de>, Hangbin Liu <hangbin.liu@linux.dev>, Alexandre
 Cassen <acassen@corp.free.fr>
Subject: Re: [PATCH net-next v5 00/12] psp: socket-less associations and
 tunnel mode
Message-ID: <20261219183808.45859d64@kernel.org>
In-Reply-To: <20261217-psp-sockless-v5-0-toddfreed@meta.com>
References: <20261217-psp-sockless-v5-0-toddfreed@meta.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 15:47:06 -0800 Todd Freed wrote:
> PSP associations today are bound to a TCP socket when created. Traffic
> on that socket is encapsulated in transport mode PSP, and encrypted.

For better or worse there was a YNL patch merged recently which tries
to de-dup the policies, so this needs a regen. Otherwise code gets
out of sync:

diff --git a/net/psp/psp-nl-gen.c b/net/psp/psp-nl-gen.c
index 38aea686a407..419c820ad058 100644
--- a/net/psp/psp-nl-gen.c
+++ b/net/psp/psp-nl-gen.c
@@ -73,11 +73,6 @@ static const struct nla_policy psp_assoc_del_nl_policy[PSP_A_ASSOC_ID + 1] = {
        [PSP_A_ASSOC_ID] = NLA_POLICY_MIN(NLA_U32, 1),
 };
 
-/* PSP_CMD_ASSOC_GET - do */
-static const struct nla_policy psp_assoc_get_nl_policy[PSP_A_ASSOC_ID + 1] = {
-       [PSP_A_ASSOC_ID] = NLA_POLICY_MIN(NLA_U32, 1),
-};
-
 /* Ops table for psp */
 static const struct genl_split_ops psp_nl_ops[] = {
        {
@@ -190,7 +185,7 @@ static const struct genl_split_ops psp_nl_ops[] = {
        {
                .cmd            = PSP_CMD_ASSOC_GET,
                .doit           = psp_nl_assoc_get_doit,
-               .policy         = psp_assoc_get_nl_policy,
+               .policy         = psp_assoc_del_nl_policy,
                .maxattr        = PSP_A_ASSOC_ID,
                .flags          = GENL_ADMIN_PERM | GENL_CMD_CAP_DO,
        },
-- 
pw-bot: cr

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693831;
	b=YNQrjp2zBiT0keQVaCbYmZXLJInRIq5DRIieSNRhtljJ+jAGvthHxBA6cf6rTUixsuJB
	 SJoiLQH1Y66i1yR1Nxwv0wemg2+6h+oy7les9sAeo9LzsLDhoKT8hvkdLaH1jWI5b09Ur
	 k5hmzF3oXaEFlH69G571VHOKB11/IyK9Roy4zqfmTLZlwIxoZGBWPzp9vN2A+HDn3yqST
	 I6enniN0bU0obm3rmf+Rbq4mil6gl0/5hEM70uX6PgORyA1N8TJ8DAxnLXpRdWS4H9UoD
	 xz6ZhjTEWJNVFO55L2iuplyeuxGvwjyeo0cMhCK1rDF6UushAy5PZonJfu3fSpsd4tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693831;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=Ggnh0PJrQky+WVp3SewFqnm2RSl1UuQjnMq1KJpCEztw1bz1pcWsVofYPez3JT7mbfmW
	 COzgRZkhImjaeoOXZeO2Kklh35H82pUDI0r2oHk30cslq7kadLJsFzVFrUYRG06Kgc6Cq
	 rUc6Bt5M5jmd+DcTXaxwifgr87Vv6GxJ3im/OBD5Gjaw8d2AUkvADYhIDMMuCYxCLaCSx
	 Q9fufAP0xYfeZBvvYh2KdSmVWr+Ky+FZz7cqJm5qNeWvgZ9lTd/Q7QGJrusJ07bTOeAL4
	 lmplc899lGV5GC4y4dLfnyRwH39msY7W2a5ByPCFsymdYQ/FblctqcuLG3bFmmcHVbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMxfulJL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF96606A31F;
	Thu, 31 Dec 2026 05:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMxfulJL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B41A11F000DB;
	Thu, 31 Dec 2026 05:10:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798693831;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EMxfulJLB1I+lPoDqzwJyBLRxLSLB9ZJWRUQVmPsbMEVQZAVzrwF80dOxdfenyGqZ
	 m93f1c/bFOa06KdewPXCtn2xJj4U9qWrarKTVx9ypymmu7IoS5NoL4gd0KdlwRIcr7
	 MCeJnUx5Zda7Pfk92YSLxCOuoK/qoM0LOoiCcrZwQd9KpGU2m2FqsFvdHJf7ZIiuLt
	 /moKkdZwos65y0d/+WvJcD9r68uq3g/7+vlXSb6YwsirjqCxnzi3rT9oIV5OScSIU6
	 vk0QGFqXvOIoaaCuMRYu+mo3axgaabDV4VOjgffpzXcL8zBHGGCmNaaFdzd/S/FgUO
	 YrzgqTGKsIGjA==
From: netdev-bot+sinfo@kernel.org
To: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 rds-devel@oss.oracle.com, Allison Henderson <achender@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net v2] rds: isolate congestion maps by network namespace
Date: Thu, 31 Dec 2026 05:10:30 +0000
Message-ID: <179869383032.3287.17712714461606783867@kernel.org>
In-Reply-To: <20261231.bug107.v2.signoff.ae034a255665537a@jaeyeong.cc>
References: <20261227.bug107.ce099c3dc12d3d25@jaeyeong.cc>
 <20261231.bug107.v2.signoff.ae034a255665537a@jaeyeong.cc>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.

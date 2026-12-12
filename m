Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797116274;
	b=tJnsiTlAw0CRdMhQJ/kc4/KNJ22Qx9mYcEaHK+3K2CDytNesJfIyWxYzan6U39kJd7T9
	 k+P6yQhNzn2iLyzgPuuPeApD++W7U8E4oQXHq47eC/Ml6QgYLCM2V+d/saGbUB/r7mD1u
	 rB3lTpsrTqEH4LEV4VmhIgidBoUzAcQaKaIg1tR/KjrnXo3N2iwQBWhsp0NclDt3thAxz
	 X4zHLcWHEoxgKmz45ZV+TG0z3I/uGxO6nRdrCJ/6Q2s2i4QYopWoS25jDdd+Kut+2MsLT
	 vKx0peM07+5o3tIKgMooF/jNs4wJfw2sog/DIDG9QV/3k3DQnzz8cCv7M4LzOkYkOOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797116274;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=OWywqlKiUW7CWXLci9NhM7f7CO8su0Mqi09nmMwPB1AkOybG3Rb5nZXcnbnOFMd7z/Jg
	 C5IOfuj+d+UtCBL0M8008bbpFvNerPnuOCREp0pWqlCA2DWL8gUyG3LFskelV7rpzVDB6
	 sumz0PqhLaAzSsEsieT4RqhPV4ZwwtoK+YCaQqgA/i7Q505FNMwWgELvUe2Q8YCWqDFO5
	 69myBDAEtwpOXGM7a9g4HlFVIO+3h8QlpNI82TO9zWsiy3h9L30Fwec5Yc+mgPqvvyoXm
	 51hCU9y6DHxCs6xp0Vm/jIiZWCc1A1za4qW9d3f60Dhf+9TyC6nBhWsmu4+FX/4ZmmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlSEFFIT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C76B606A31A;
	Sat, 12 Dec 2026 22:57:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlSEFFIT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF9731F00936;
	Sat, 12 Dec 2026 22:57:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797116273;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jlSEFFITYKJIbIJJ9hMc2a9Xkk0jlnSJDLkqNVFR7toZ4348+6Az7pkG65u+ONs33
	 Do6E2o7PBV8Gjg75cStt3Abm/y96+oSsVpPtCkhPWW1GCsUa5DrRGc8OnuYlX9IoTy
	 UFfy6EZsrQwknDEkKgrkl7UgXIHwTJz9JgNJ+871jzKSPWKXhKCdf9chG84ormvZ3/
	 hi59CkZQH56EdAx4aivooktPRk4UVmZ6CL4MzhCoNXvwP1hj6zrdLWGAO/2MqecQni
	 Z+Gpx0Wq3JjWnXlZNLv0JDuMiJ5qfs0vdsV5oYG5M0YyceHUZnx3vLWTn7+ISx2YMg
	 owQSNSJ6uIgaA==
From: netdev-bot+sinfo@kernel.org
To: Bryam Vargas <hexlabsecurity@proton.me>
Cc: Eric Dumazet <edumazet@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Dust Li <dust.li@linux.alibaba.com>,
 Willem de Bruijn <willemb@google.com>, Paolo Abeni <pabeni@redhat.com>,
 "D. Wythe" <alibuda@linux.alibaba.com>,
 Mahanta Jambigi <mjambigi@linux.ibm.com>, Jakub Kicinski <kuba@kernel.org>,
 Sidraya Jayagond <sidraya@linux.ibm.com>, Ursula Braun <ubraun@linux.ibm.com>,
 Tony Lu <tonylu@linux.alibaba.com>, Hidayath Khan <hidayath@linux.ibm.com>,
 Guangguan Wang <guangguan.wang@linux.alibaba.com>,
 Stefan Raspl <raspl@linux.ibm.com>, netdev@vger.kernel.org,
 Wen Gu <guwen@linux.alibaba.com>, Simon Horman <horms@kernel.org>,
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org,
 Wenjia Zhang <wenjia@linux.ibm.com>, linux-s390@vger.kernel.org
Subject: 
 Re: [PATCH net] net/smc: bound the wire-controlled producer cursor to the RMB
Date: Sat, 12 Dec 2026 22:57:52 +0000
Message-ID: <179711627219.3294.12920023614319288887@kernel.org>
In-Reply-To: <20261212-b4-disp-a52c9954-v1-1-b71830deda05@proton.me>
References: <20261212-b4-disp-a52c9954-v1-1-b71830deda05@proton.me>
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

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.

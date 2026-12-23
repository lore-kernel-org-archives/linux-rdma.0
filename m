Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045422;
	b=e5oQllWJABcUAZ5Q+ot6o02toe1NY1hgwcqMiWLXGOxsNTWTeiLORkVJPphQyXnllcEX
	 fM3LAGH4k6glrgYKmQ3NoM7MueaXikYGqdRE6nG3s1ol5jjzta/TUKaV8Hu8W8eFWZKgP
	 5eHsct7QhEjewWZ/aonylPkugaOfdH74/ZGFtXyyQw10h0g67hPkG8q1ileMrbY5LxuGD
	 xbEhdxXJlhyaOudCKK7DGWiiweIq4F4LHPnrtMSrfv73glbWI9gT/wIPtyIV8hAZGBHY0
	 0hjo+n8JW6whZ6k5t5tu21OddwJaLHEj1CVSyBWHU2insv2lzsDTRrI1NDpGnYRw5nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045422;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=qr11omTsggVqQ2scM2XtS8c1V/FggU3DHqG5S76hkjCc6CQBi8nGjbk8PCnNxWUoFnb9
	 LjiBdXVPtdJTqJCds4s6XBEwfzRyh2qGT/rxUrx0igW71ML0v38kVzLxXPiAKO4t9lcz1
	 oAkVMrHbZWwOX6Joo0DXJBZZqw2VBqrY6JpI3HsBRnOSig1D0xX6yEjPNLbXa/yK7ifPh
	 Ctz+PzS5YC2TdbIO++TFGnovQk4P3S6xjuROamq0KmJK2emuJhVpoBJHjU+f1zQHjefRn
	 cPl+f5Yi2m9YdFDz+mMoF7YeW6oStbzNSMZhMwiflUmKHbQYRyHs+cSQVmEPs405Hug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOda18hE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B75A606A31A;
	Wed, 23 Dec 2026 17:03:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOda18hE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55ED81F000D9;
	Wed, 23 Dec 2026 17:03:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045421;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eOda18hEpfb60DnYgVdfU78P9QbbKRtey1W29usNSJb96OUG3xqXR+FIRCo11srzy
	 1QEvOO+24vlF8R8D8lXc9hspQ2n66MKBVYgnuCwT1u+FoAneA2GDv04BRaoT/QXUO4
	 SiUOQ6KjkJZGHwVGQYGk0JQ6KXw3KOqYYQUlGrsadkG4r0MvSWSsiNtNeB2KP9iwOt
	 4Bv5sm8I1yZ6OBoi4kjmEu9dT1uKIgKVrY6VrPhP8C0EGF231p/J9UozdUft2dTKAY
	 tkLALgJZu6CFkJvvDtUmtB80uE3snUj29xewOz820ufFV9o2vbF6Qxwkqw5gFKIAtg
	 4DAtvnOmR/+wA==
From: netdev-bot+sinfo@kernel.org
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
Cc: "D . Wythe" <alibuda@linux.alibaba.com>,
 Dust Li <dust.li@linux.alibaba.com>, Sidraya Jayagond <sidraya@linux.ibm.com>,
 Mahanta Jambigi <mjambigi@linux.ibm.com>, linux-rdma@vger.kernel.org,
 linux-s390@vger.kernel.org, Tony Lu <tonylu@linux.alibaba.com>,
 Wen Gu <guwen@linux.alibaba.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net/smc: update link references in smc_cdc_msg_validate()
Date: Wed, 23 Dec 2026 17:03:40 +0000
Message-ID: <179804542085.3287.8006338285816503365@kernel.org>
In-Reply-To: <20261223170145.74857-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261223170145.74857-1-zhuruofan.zrf@alibaba-inc.com>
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

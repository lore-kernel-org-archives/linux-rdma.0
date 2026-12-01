Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098120;
	b=z9Pf8a1irkQNJAkl+V1YpW/NB6AkFH5/gu+OjyqezHMX52grQNdxsO7Z4Kc4HWNuaIPG
	 h9qfj0FN8jgVRnTR1JFRg+MRSZ01s3E3zFYK1lDyrKCSw+9TDwlZ+9nWgcYzquA8h03kJ
	 mn6At3iZ5PXMObBuz0tvErNeaxxZyx+DX28CyaKGnBkdPV1gP8//qpoOxtz307+PY1aLe
	 TZiYk53u7rVYp55d7P84fjvuWHNoZCus+0vpI73+j2jKEeCFbjEof1QKeT3a5zduAQ8wW
	 gX3FJGKzqlOIImMZFCcZg9puComc3sRUPHvzplTyyTMFS7mCiLXKWct3+04Mms6zq1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098120;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=OH6emWhnszU2WzbOmWZtFoc0J6+hbNA7zYKQedy3c3Pr40gseVHCU9lYkTT7SszwLnSN
	 1byuaymdBzXvCWyregUFvnKnaOV+5PEOA8cJgdj5OZ6s3BzwYCYy9dOkKBFqPWf+iKIi7
	 Lw38auE2uhlMzVIRbgOy2jscji/WzcVF40czuprjMv3HQzLNDnBm4nP8ZHLzaVoFpjku7
	 /BRhjTknSyCUhgWJwceXn1DJnTC6t7A5v4Ir7WzOfwBdc06M21oBMcBKVTG7bgfLNZihi
	 r3vft4nINNmRyR6qFUJ6WFB9pf99znKxfyk/QPpLFC/qXHiVTec2Df6AkM+vgmj2xvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYjw2cHJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17FAB606A31A;
	Tue,  1 Dec 2026 04:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYjw2cHJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5322E1F000C1;
	Tue,  1 Dec 2026 04:08:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796098119;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eYjw2cHJTqMEx86FmKZun64PKESUb1CrYOgj/vZiA6GjJI/+wwdGLcw7phZ46J+GM
	 cs/w4o9vcH+9px3ntes7X0kg07CNz4Lsy91cXFw8a0OcjRkAvFY3b703WAv9QHKxqy
	 Y7g42u0zgAXiq6HgZMgxd5XW74TVaecEpBrBgZJDJ5JMqoh6z7MbOI4icCsZZewruL
	 bUwCyVgreoOw2YEF6z6DvZG5SqBC1vNY+b8G29k4n6gBaiLta/JgyzCVuZcv1O/Cmy
	 EoqolJ5+BybiQbf0MIpsxiAco87M5bKQPqhpMfMRd23zs6JEigeAAUvspk6NKwwvRF
	 iejl/SDSZMNbg==
From: netdev-bot+sinfo@kernel.org
To: Wei Hu <weh@linux.microsoft.com>
Cc: longli@kernel.org, kotaranov@microsoft.com, kuba@kernel.org,
 davem@davemloft.net, pabeni@redhat.com, edumazet@google.com,
 andrew+netdev@lunn.ch, jgg@ziepe.ca, leon@kernel.org, haiyangz@microsoft.com,
 wei.liu@kernel.org, decui@microsoft.com, shradhagupta@linux.microsoft.com,
 horms@kernel.org, ernis@linux.microsoft.com, stephen@networkplumber.org,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org,
 gargaditya@linux.microsoft.com, kees+treewide@kernel.org, kees@kernel.org,
 mawasthi@linux.microsoft.com, weh@microsoft.com, edumazet@kernel.org
Subject: Re: [PATCH net-next v13 0/5] net: mana: concurrent HWC requests
Date: Tue, 01 Dec 2026 04:08:37 +0000
Message-ID: <179609811780.3305.13441355847769906346@kernel.org>
In-Reply-To: <hwc-v13.ab4ca86c3bf24a51ad8a84cc8a0220d1.0@linux.microsoft.com>
References: <hwc-v13.ab4ca86c3bf24a51ad8a84cc8a0220d1.0@linux.microsoft.com>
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

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.

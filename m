Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317657;
	b=VYP7dLzsDxjG2PpysSPg5LfcVsNd7MI4eme9R33CIkOZ9tQcJkNZvxOio0Gh4/vYkqUJ
	 m5QLe/nA2WfudY1Sq3G+9U3uusa6IA2jAE/uLh5Fdm++mBG5kWwi4GomJMKd0btgriwlN
	 KjBE3kZhrnEYJZBlAYauasjfkD7O8Rt1qTZC5axLk76OTl07SAPl1prMRcKsl1Y353x96
	 QTXg7Ge7Oix0Y2SiNsubpEJvjHQd74bUQpAe5tl2JYEX5jGo36y7VtAB8opbQWU59In4H
	 w9QrtosUk66HbnwS3z2b+xNIwYyw5sFGXB8Kl1oBV8W/tLg7+Ppssdwy9Lqn6z3tnLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317657;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=AtiewwE5+m6f9dV9PSu6sNUzql1lzKhzvSocnOFf8gE=;
	b=Ka6c5Aqbcfeb5HXUVP1m04s5KDYZlJXn/Ii2Dj4b9lG4V4V7AIlYehJxlvAj9rqtdqJg
	 VejFIi9pyZfsUtN+NwDvbDZ1N1ekJuHHJnP5p1vcCa7XGrOi1phK5CLeRZJEM4YwnkLs1
	 V3wUks9F0W9/izfc1HRIEO6+xtN1vKnMnfWQoAKQk1hHjndzEwKRnSjtJgz5LR+pgShvm
	 4on8fw/tJoFzgZYiDf/tTpxQVWYYmeXeB5oJsxUDFyUrJlUU9O5i7/mdTbCpFgjVUQSwF
	 n7mELQgHBtFumPhQuin0IbNpSwmx12UCyW1T1tCC3rnZR0Jhoj7/V11BYQoAMgiULxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=O56TIO+G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.18
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013018.outbound.protection.outlook.com [40.93.201.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86215606A32C;
	Thu,  3 Dec 2026 17:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86215606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=O56TIO+G
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E/8kIW/N97KycuOs2uFHWkqG6nCgkUXUunIjMvpf5lvnFZV0DsAKHSoVzWCLIgP9CMXMF6fbGRU0V63VJ+Ix6usEbnibIV3eQn8Z9j1TQPa1mCcN52KImlPww4nhU7sIvqkOErnDM4lq6HssH6KHt/oHfIb2lqTF86RzUNL08aBRyIB1WVX/cjwHhVjLtwFNQ/5zB5U6yJtTyTfSzXvjtA+XA2H3/EDavzkwuT4jgPNPft9t1eXkU41Zw4c5Vsa9CO744LbW4gJpoYEyVT3DKWZ9ZVVPk2V1BkAQdxzOQTBjCXisqwUCxdYvbi22T0hAGSm1Yw7tq7sxsUxBdu8YpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AtiewwE5+m6f9dV9PSu6sNUzql1lzKhzvSocnOFf8gE=;
 b=qKtzBNmLUCkX+GMoCAd2xPCH0AzyUJxN4OHuvHXEJeEmhy6hl15xM3wjQ6E0X5a5wBi4fm9xVsrnpsuuAJGkCMYXsS1hyTZGZ/PYSQLcAbU2RN/TrkNYRGKGacoEDR4LPyvEkgxLXYcTAprEJz2z7n/0u4ReV93Axn+dZpbPDL3+Qhi0frK68VwoIQo1VwsGg99Q4F3opwq1+YsmEPN4USrZYibJnnuvB908o672ipV2XPWeG/VJEd0I2AJFdeq5O90KLztlSAdigAwDesJGNpKHpeCUZ2exohSWjSz9bxyabRLYjgmZGeDH1h9fXKqzyQ1T8xhQnlROIgMxKnTEfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AtiewwE5+m6f9dV9PSu6sNUzql1lzKhzvSocnOFf8gE=;
 b=O56TIO+G19CCWwOZmZh5Q1rkNNe8xiFoc83VWzjAgusIps29WQX/ETAUBZAEcVSyGYYyP9wxjrEVDUtNhq9oAUGYrSiZ1lBZFUnw99SZIDMTr4gNkqMSmv2QB7dMtLDf7BnYN+1ecqX0ljNLhFbKupNbdKQ0gczLg/xfimbr+znFpEdhE7/YmAYO4CwxDX6xGWX5xJlj+ExrgZKPsihLlx2N+Fx8JCQitjv2hKsxh6MBXECVsxAuezkArpXSzL8Mvfc+mtB88VKwv7CzMjo7V9ldLGh1CUv+TD748IABBIaJHfR9kcTr+bsn3jFqF+buflOxfA1zZGat3bz9L3tPxQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22) by PH7PR12MB6443.namprd12.prod.outlook.com
 (2603:10b6:510:1f9::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 17:07:29 +0000
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205]) by CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 17:07:29 +0000
Message-ID: <81214b88-7fbe-47a3-bf3b-78997194270f@nvidia.com>
Date: Thu, 3 Dec 2026 18:07:22 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net/mlx5: Fix divide by zero when a function has no
 completion EQs
To: netdev-bot+sashiko@kernel.org, tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, gal@nvidia.com, jiri@resnulli.us, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, parav@nvidia.com,
 saeedm@nvidia.com, shshitrit@nvidia.com, shayd@nvidia.com, yishaih@nvidia.com
References: <20261202130435.3442321-1-tariqt@nvidia.com>
 <179630359095.3146.11442998864309690747@kernel.org>
Content-Language: en-US
From: Dragos Tatulea <dtatulea@nvidia.com>
In-Reply-To: <179630359095.3146.11442998864309690747@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR2P281CA0085.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9b::12) To CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CHAPR12MB999248:EE_|PH7PR12MB6443:EE_
X-MS-Office365-Filtering-Correlation-Id: 34534277-e7d8-441a-2742-08df515fe954
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|7416014|4143699003|6133799003|18002099003|22082099003|10067099003|11063799006|5023799004|56012099006|261026140227099003|261026121527099003|261021121427099003|261028144727099003|261022105027099003|261102130727099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	dc4QZHgYVpvp+q6cuBrLz0bVnMEyMyE+CMH7z3V+JMgv8uoe+8JRWKHMtd2DupjlvZbNeRz90zVh+iioOk8s0lxWUATsIxycP0R2kTxllAvAoXO1xgOXTYFKn3vEMjuydauz2EflFC7GXxIySMkGP1obJt8Fk+8J4iJBueI3i7DLbAUUItKD4V9koI7hOeTwYIYoYrAbUzzs4ZzSIrSlazvnn/x7L3JFSxyJ0OBtEKrjeY+jJiqKGhwGWS48RVj1NoqyAfFpizQ/0vGkfCYSbjv/GmfwWGoJ0vsC5FQK2Jq4aVeEJD1kfjc33B7N23dU3LzeSdCvaX/NaDMAKulBVj6bIylFqTiYILdRAhMhX8jpbMYKJYOx9mRiwy+WW96g1euWzfIpE6T2Yg4sp/O0Phs/YiQPr1GBPzj+ByUZyaxizY+aLtfLlZWq+31sl2zHrC5JNjKfcdfI80TvQkrk+IS0KDQvCGw2TTtwdaHAH+dn1F/jvMIFru0Tpo5mbpKqURzO5FiJoGSlPXcPWr4IO9YUKQ90KEh65pmxHozRvbM3dq1Xe7cFfD0waaoas08jpzigUy26xljNBnhbUtQt7zvjKUXRHTAq5DqNQ3XtrhhosBjBQMoaEsnTQX9b4XRl1lFU29SGJphTetxOEGM4/omCBQ/x/UVTZOI/dvIeDts=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999248.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(7416014)(4143699003)(6133799003)(18002099003)(22082099003)(10067099003)(11063799006)(5023799004)(56012099006)(261026140227099003)(261026121527099003)(261021121427099003)(261028144727099003)(261022105027099003)(261102130727099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?R1M0SHVtRndTOElLR3VtRlV2TFl3THg3SEh1ZVVPaG5RaUY3VVNqeWFub01J?=
 =?utf-8?B?c3EzUnY2d29mSjR1citpcG0wMzAwQVArUTJLTGtHaS9CK2thbDYwd3Z5THI1?=
 =?utf-8?B?WTYxUnlldG56bmpwRXdJRlJ3TWFVMGxFV0IwM1lFZUdibG9OcHBGcTVvd2dK?=
 =?utf-8?B?UFZqMXRxbFhJaUVFQ3RtVEZDeUJCTTR3Mmh2WUVmeUxuQ3FjdFBhV3ZtaEhB?=
 =?utf-8?B?M0ozSmlxaDZBY2ZEcHptbGNTOTlNTmw5R1RBK1M4RDlaS1NSaC9NZTU0V1dl?=
 =?utf-8?B?bGZJWU5EWUVHRXgwYXdFdUc4N25XYk9RM1lEdUN4ZUFwVVJnY2MrbVpKK25l?=
 =?utf-8?B?bS8xMmw4SThPSGd1Q1dkL1diYUJtTDZsWHNCVnZrMDZhcWRCL3FZL1lPOHgr?=
 =?utf-8?B?TExGV3lIcUtLaWRCYnNCc2R6QkN0clBTbkJpd1ZqTjh6Wm53bnJLWERDdmhq?=
 =?utf-8?B?QS8vM2xnTVBmMXpIbkxjbW40ZjZEekZZRGh6ajgwTnkwS2VKaWxpRjRDamRB?=
 =?utf-8?B?cE1FQTU1WFliSnpJQXA2aFBycWM0djVTUTF4dmp5eEVvcGtCVEZhQ3ZrcGk4?=
 =?utf-8?B?WFdGb0d4SXpGRE5nb2dISXlBa0lGWkRieVdxbmhYMlFvS2t4RU81SlhIYlB2?=
 =?utf-8?B?Y00xUTlyVHYzOWNBblNMYUc5eEJWNkJRR3ZlSmkzaWRoU2dpLzFQY2FBbm14?=
 =?utf-8?B?Q015OWdqUG5Nakk0cmFZY2hiQllaakIxSzdTRk1GV0FiQ0czU2dxRk9UcnBk?=
 =?utf-8?B?QnMrQlFBM2gzVUU1UGJiOWFHbkwzdDBxNklhL0JEdkxYcVNERENHVGYzbE14?=
 =?utf-8?B?ZzdKYnBNcmFlVjJlNm9CbHhILzFublhnM0M5enVaalNDM0xFOU1TRFpRaWJt?=
 =?utf-8?B?QnE3ek5qWTZURzcwNVZaSklic2E0TGxCNzF4d25BWlVxeTI5S2xZY1VHdnRu?=
 =?utf-8?B?MmkwcUNsZUdhL1gyN2gwYUd3SXhsY0FqYmovdkNxWTcxRVNkQ0RIMW1PcUJr?=
 =?utf-8?B?V1dQWFdKNVV5dFNTcC9DRUp1RjlLKzdoTEJLUy9pQm1oQnZvZzAzaWlhQU1o?=
 =?utf-8?B?dm9vN1ovT213MjcyUE1QYTg0TEZqSG5jU2pKOVN2YW5JSFM5VHlxMXQ1VVYv?=
 =?utf-8?B?b0kvUGE3bCtWM1N3K3JhTnFIaGxWMWl4WGVLeVUxVlFaK0VJY2VvKzdnOU9k?=
 =?utf-8?B?VkFUY0ZGTFZrdVptbjJEQS9nTzNSd0V0bU1SMGVKNysvSGR1ZC9hZVI1d3VM?=
 =?utf-8?B?VjVOYnpYTEsrVnViK3h4aG1GVU5RcXRFK0lvWUxjNy9sQ3NIbDRXam15SmI1?=
 =?utf-8?B?RGZ1emxSLzdyQTgvZjU2Z3JzQzhkdi9wQ0M5RzhQUzAvaDQ1Q1hUR3dnaHB1?=
 =?utf-8?B?clIram03VFQvVm0wbW1SNktZVUpmQ0FNR3hjcVhZSHdETHBvYzkzVXVnMGRZ?=
 =?utf-8?B?MXBrYW5KbEV2WHZtTFo4RFU2Tm80QVAzY0F1azJWa3ViLytMNTc1VUpOeFpO?=
 =?utf-8?B?OE1iRHNCRzdhcGUwSVFNWjdJYTFRcHhabFlROFkrTWFWVWMrRkt2eTdRU2lk?=
 =?utf-8?B?aEY2SHNFbndiRFBDQUNVbzh0dXdONzNZSXlHN1JPb2JDQmNuOG4wd3dUdXA5?=
 =?utf-8?B?K3M1QldBRE1yVlZub0h5Uk1yY2ZNL0RwZ09XVUZzNFFmVlBTZUJ1cGNxUjZO?=
 =?utf-8?B?TlphY0EwTDd3bXlDMFRaa1RjSFZTRXNBaWJFSG5HUlprL3BTNVhwZnV0VXdU?=
 =?utf-8?B?VlM5QVB1QWRITURVVzBwV2MybExsWURzR1d6TGY2ODYyMEdEOVJRYUtOaEhW?=
 =?utf-8?B?R2NtS2F4ajk4UVJOVEdLdXVSYVN0MEJmQUZGRFBsNFM0V1MxWVU3OWJ4NGU1?=
 =?utf-8?B?cktFdWtINzMxQ0tVSTA1R0VDZzk3c1c5KzA3cXRsNGtobzNIYWVzOThDbml6?=
 =?utf-8?B?bmgzanVoSHVURkhvaVJ0YWpna3RvOTdNRHpNSS9TQ0xuSWM2Qys0REhKcTBG?=
 =?utf-8?B?VVA0anErbzNNcnpnZ2JMakVhN1hOVDhJTVQrTllmWUl1bkFBZFpsV2FFdXpR?=
 =?utf-8?B?OHlhMzFaYWRYMllkMWZ5NERkL2RCaXhLd09oVWF0d3pHSGV0T3RsY3lzZnkw?=
 =?utf-8?B?eGdzWkdGVXhZV0U4KzhUOHZzZ2RKMjVoVWNZeDNraVZDeXpCbmpHQ1h5cThB?=
 =?utf-8?B?bDVxWmtHM1JpaHFYV0ZWOUh3ZjFkL29GOGRFNnFLTzRPZSt5UVlENVJGSk9O?=
 =?utf-8?B?ZkRFQlUxbnFHRXZxN3pwbThwVU9ncHBOVFczVisyS05Nc0pOYXh1SmlCRDc3?=
 =?utf-8?B?UnRVY3JXbWRQeVRFVXhVRTJwTzJOZmRjNzB6d3VjT0JoeDdMNjBKdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 34534277-e7d8-441a-2742-08df515fe954
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:07:28.9383
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nUQuhe5aS0d8TUESv26OF2VHJCdkZJ8oDZm+sS47zIdFSl+9cyvshFDS0X14gbqwoNcxyfnnWajkVraTT7iwtA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6443

On 03.12.26 14:13, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 · Medium: 0 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] The fix is incomplete: a function with zero completion EQs can
>   still load, and the divide by zero is still reachable.
> - [Low] The new -EINVAL in alloc_rmap() (eq.c:933-934) does more than
>   disable aRFS.
> 
> --
> 
> net/mlx5: Fix divide by zero when a function has no completion EQs
> 
> This patch adds a zero check on max_comp_eqs to the aRFS version of
> alloc_rmap(). The check stops a divide by zero in alloc_irq_cpu_rmap() when
> an administrator sets max_io_eqs to 0 and ODP is enabled. For non-SF
> functions, alloc_rmap() now returns -EINVAL in that case.
> 
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/eq.c b/drivers/net/ethernet/mellanox/mlx5/core/eq.c
>> index d11ec263d53c9..0795ee24ad7f2 100644
>> --- a/drivers/net/ethernet/mellanox/mlx5/core/eq.c
>> +++ b/drivers/net/ethernet/mellanox/mlx5/core/eq.c
>> @@ -930,6 +930,9 @@ static int alloc_rmap(struct mlx5_core_dev *mdev)
>>  	if (mlx5_core_is_sf(mdev))
>>  		return 0;
>>  
>> +	if (!eq_table->max_comp_eqs)
>> +		return -EINVAL;
> 
> [Severity: High]
> Does this check close the divide by zero for every function that has
> zero completion EQs?
> 
> The check is only compiled into the CONFIG_RFS_ACCEL variant of
> alloc_rmap(). The other stub still accepts the zero value:
> 
> #else
> static int alloc_rmap(struct mlx5_core_dev *mdev) { return 0; }
> 
> The check also comes after the mlx5_core_is_sf() early return, so SFs
> never reach it, whatever the build config.
> 
> With max_io_eqs=0 and CONFIG_INFINIBAND_ON_DEMAND_PAGING=y, get_num_eqs()
> computes max_num_eqs_24b (0 + 4) minus MLX5_MAX_ASYNC_EQS (4), which is 0.
> mlx5_eq_table_create() still succeeds for SFs on any build, and for
> PFs/VFs on CONFIG_RFS_ACCEL=n builds. The exported mlx5_comp_vectors_max()
> then returns 0 to callers that divide by it:
> 
> drivers/vfio/pci/mlx5/cmd.c:mlx5vf_create_cq() {
>     ...
> 	vector = raw_smp_processor_id() % mlx5_comp_vectors_max(mdev);
>     ...
> }
> 
> Here mdev is the PF core dev returned by mlx5_vf_get_core_dev(). This code
> runs when VFIO dirty page tracking starts. For example, the ECPF admin sets
> max_io_eqs=0 for the host PF, and the host kernel is built without
> CONFIG_RFS_ACCEL. The host kernel would then hit a divide error here.
> 
> mlx5_ib does the same in drivers/infiniband/hw/mlx5/main.c:
> 
> 	dev->ib_dev.num_comp_vectors    = mlx5_comp_vectors_max(mdev);
> 
> That value then reaches ib_cq_pool_get(), which is used by nvme-rdma,
> nvmet-rdma, iser, isert and srpt:
> 
> 	vector = comp_vector_hint % num_comp_vectors;
> 
> It also reaches ipoib_transport_dev_init() in legacy IPoIB:
> 
> 	cq_attr.comp_vector = req_vec % priv->ca->num_comp_vectors;
> 
> Would it be better to reject max_comp_eqs == 0 where it is set, in
> mlx5_eq_table_create() or get_num_eqs()? That would cover every config and
> every user of mlx5_comp_vectors_max(). The check in this patch only
> protects alloc_irq_cpu_rmap(), on aRFS builds, for non-SFs.
> 
This makes sense. I will try it.

> [Severity: Low]
> The commit message says:
> 
>   Handle the zero case by returning an error for non SFs: aRFS
>   can't function without it.
> 
> This -EINVAL does more than disable aRFS. mlx5_eq_table_create() treats it
> as fatal and destroys the async EQs:
> 
> 	err = alloc_rmap(dev);
> 	if (err) {
> 		mlx5_core_err(dev, "Failed to allocate rmap\n");
> 		goto err_rmap;
> 	}
> 
> mlx5_load() then aborts with "Failed to create EQs". As a result, a VF or
> host PF with max_io_eqs=0 no longer loads at all. Meanwhile,
> mlx5_devlink_port_fn_max_io_eqs_set() still accepts 0 with only an
> overflow check.
> 
> Failing the load seems reasonable, because returning 0 here would leave
> max_comp_eqs == 0 visible to the mlx5_comp_vectors_max() users mentioned
> above.
> 
> Could the commit message say that the whole function fails to load? And
> could the error message be more specific than "Failed to allocate rmap"?
> Nothing actually failed to allocate here; the real cause is the devlink
> max_io_eqs setting.
> 
If above works, this will go away too.

Thanks,
Dragos

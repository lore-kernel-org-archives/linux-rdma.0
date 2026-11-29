Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795943783;
	b=fn/2INZ5QgNgNvl6lhlXId37UdDXUZVziYa5p6VuIDJt8piaQeo16tS0dDG+9y+IiOHJ
	 gzjeyPEM7M+SB1jlHLWUV02EKFk2mw9ePCVDiQwxD+eKfxQXxbUvE4+1pvKeiEymr6ony
	 g4Hnt1nORKkqj6lnwXp6tsbDdBI0PC5lnzG1xA2gNiZGYcZvQgRQy0LWhdWmkYOFFzUNZ
	 RwaZb/HRudUht3pEJ05UzjN1UNJ69Nla812Ekzk7pb1XiB+HAfUBUuSYLNHXulmVcO0U2
	 7VVdyt7DzKqUXnkvHOTxoAq9qjDWf8M0nco1JMotLAvYebxKDiHRjGcM3tW0vZzbRcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943783;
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
	bh=td5FBvcQVqHpzEWJ3oUYFvKVD94Lm7YAtXmO5p4bK98=;
	b=2CiPePpmdKSoBDtFEOComrTWfKRdWKH8103FiTj9xyWXD0YSHep0thqJB0tXEV5SMSE+
	 cdNoH5YKHuaOhymvMhE5aHzcQvPO8W9buZGtpeos4ifj3zJH4FRV9tZpztMRNUSWfiGdJ
	 E6W2wJ+qCVxP2uQmEP1vijx6C7I7qLW0DFvBmcGrMnaPlnsqKXbZg9P/jACwFqlB3rVdj
	 GmOo3Z4Jap/lxB4WNtm15eL28lhjy+dAjEi1yxNoImkFPwRwgBkBEXQ3ew+SbKwu8CCWT
	 Uf1SgV7xkKZAlmoPDfgK0HAwBZM3ltZRy8RNxdqEGBKKSH3+Jkkw1vYPM8uZxWQbqXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kAYyCsy5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.16
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011016.outbound.protection.outlook.com [40.93.194.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F9A9606A325;
	Sun, 29 Nov 2026 09:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F9A9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kAYyCsy5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=exoEi5OLwq/wQv+iPYSFSo3dWFm7r3wuGQUhha051y55F2KH9iw7+6gjIws6zwb0qjino0PoOuSOWxb/lIWjmjnPaChyGgdrDsFeBeYgZpyszKKdb5CeLW8HsHWxcpMiSBVvn9h0q9sxRg/LsCVl3/NSSKQpfm6lt8ya02GtZzOiiZ9nkJsyxjsjew4IuXt53tIsmykjEVb5/wx2rAIjzibPEFBK2TP8YHYWGtdrtMwkZfcTqVWSIGeJFVHXyCLpg2XCcBqR9wSmpwzso49ERdnI5CQrZidIrHLvvf4/OyaGVTolhUhvv4nTBmQDhFEixquY4R8EmIKIyFn+AojtVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=td5FBvcQVqHpzEWJ3oUYFvKVD94Lm7YAtXmO5p4bK98=;
 b=PHWkHWznPN6g5XGyO1YqnMA7Iy+CLMLQY5oLmYg3SL3L46tKueGOOJk3L3TS6Vj7Wu93EEvpcdxwwSjnJlueSQ7CqOWNSxvaw5P56W0OnC6duFUjrJGJdVQ/ePfT0HgbCQOzT0MBPFdsGogemamYPHYMd0nNNMjFgw7OfeN/dxDr4/0UopsAycUQ9oCvIIWSg1DbPqEcrJX5BWEP4/SpzR3CzKoJB5jYgck/ObM8NJ/vn4UMedyFQdfbJ7tAUd4jZE0kd4j1JpBItFEa8niB3cLZvCmD8RpindWr+kj/TYi9cuuyfWEz+bFVcaeazpKoEgUWv5w02UmJs5Y6uGLJBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=td5FBvcQVqHpzEWJ3oUYFvKVD94Lm7YAtXmO5p4bK98=;
 b=kAYyCsy5Qyjhv+ldvRXAwbzsLraqgoBuN3Yvo6DKJfDW/wdQAW3PW3Bg31LcMa7p/jOa9Hw1ivMd5Q7a59cnPjLHUsC35grwSWp2G9lXLEFN4yNZkuDlb39BlegScSCmTS0QAJNXzAQk2fDEthQK3D3ZTD1q7F9PRsNaKJ/t2l4R6EqNP582OhLqp4fu6njdZcflkkrT3udHOzS5uJ0qqfZTixD8iAospbI/cOJKFBDaLCF9eThb7JtZ8+H5OGBmbO83ZiEd8QhPmS8HBbWQAXwUR8YJwWXlXjsOaJ5ET+qZK4rX3tfmRLLKOsWO4x0ibhpg4sTPETsakY+UhnlSDg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15) by IA4PR12MB176581.namprd12.prod.outlook.com
 (2603:10b6:207:141::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 09:16:19 +0000
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f]) by IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f%5]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 09:16:19 +0000
Message-ID: <6a2e2a9d-090e-4bd4-ad13-be5dbb595cca@nvidia.com>
Date: Sun, 29 Nov 2026 11:16:14 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] net/mlx4: fix error propagation in mlx4_load_one()
To: netdev-bot+sashiko@kernel.org, mdshahid03@gmail.com
Cc: tariqt@nvidia.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org
References: <20261125022913.205366-1-mdshahid03@gmail.com>
 <179591990200.3146.7754207940035693581@kernel.org>
Content-Language: en-US
From: Tariq Toukan <tariqt@nvidia.com>
In-Reply-To: <179591990200.3146.7754207940035693581@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL0P290CA0013.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::20) To IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15)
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB932075:EE_|IA4PR12MB176581:EE_
X-MS-Office365-Filtering-Correlation-Id: a210949f-815a-4ffe-04f4-08df4df96def
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|56012099006|10067099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003|18002099003|22082099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	2pVLk1TLIIywqGNeMl6UfC3LLHa7cInIltxuyW2ZQXOeA5rqrw/3vV77pyAtYBQbBD2Ge/zOmb4JtXfBh06tGh/mFfRzwCKeS4woXMjb7ReO5SL/TQJGVAg42Xf498Re2L8GB+0icF4Pw9X9pAU7sCEAQ+cyFislUZjT0/wnvwAtnz5k7ufhCneQDL1QKze/untv37+MEu5BCQ234Ts4HVbs0wJNvwBXbdIYtArqnZzG9xp1LrU7yROzVMBR9KVcH6MrtczGd/eorbU0QzyeVHj0wJrpZ1vdvlhPaXoVzD6oI3bw2q4rCrA79Whgtpio2X4CZ2sijK5oQiw2qTyiMfyTDwmKRqlMUHN59435I9awhEnXZj1a93meA+ynYZ+RsM+KWgDbX713xRV1ArUJUqje/MhnJdMNZZ866s/GxUtx6IlLxqjU7DyhlWBVMueHBlV857VGjUhGRnEk+KFw7iuloMDUDiJxpi2TL0H8lCU0PeYn5O6xHe1iH9yqXfieY0YQhGVjMOU0vAR1nPPVDHb77+431UxIKAvBP9C0B73bPcX7PZnn8yCpqA+z/6cM1C5mS929OGG66Il1NTSYI22zCCIzUAjuBRI1BRI7lxGEBPjNJyuFSDM7FwA20epQlqH7bDK2FcYTv4CCAxmhtW9oZ+XgAwNibmpCga+IAJA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB932075.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(56012099006)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VEFKQmhtNXdQdEk5L2c2cDdNWUVQVUJ5c1BqQnJ2cC80NEg0U0piNnNxWk5u?=
 =?utf-8?B?cVVBenVJazJUeTB1OUY0aFJXTjl6eVd5Ty92S2lodWRLYlpxelBuYzZxRTND?=
 =?utf-8?B?alRXN2dDbWNYbUVxMUFLYmQxbHhHK2UyRXFGYi9hZlY4a0luZkpuQXBlR2V1?=
 =?utf-8?B?OE5ZaE9sOWw5S3pWZW1KUFJiODQ1bTVGRk5FaVNqekFJZ2FhWEg4SHlEMmNn?=
 =?utf-8?B?M2ovaHFNZjdVUElocmtxNTJhaENhRkNIbXhxbWRMZE8xM3lGbGhKZ3ZnQmlk?=
 =?utf-8?B?VGF0WDduQ1hRZ1FNbGdkajdseXdrcWNnM0dvTVlMNzQybm5qZW1iT0E4bWMr?=
 =?utf-8?B?UmMvVS9iWXI3WGdJL09JNFFhUGEwWVNSSjZQQ0EwZFA0bHRzNXg5dTR1elEv?=
 =?utf-8?B?eEY2SU8xV3ZhcHRidTNFS1Z2d1hmY0dwVDRUeVpHTTJ5eVZkeWt4V3hjeWVl?=
 =?utf-8?B?WVVJQ3AxazdvZUo1enRwRVRNU3VoWktvUUVqeDFTSjNoV2Q5Z3VkZWVyVHlH?=
 =?utf-8?B?ditraUJ0TDQ1Y2piOGhtdHZUTXBKLzlpL252Q0FISnhyaFZ4b0N3V0dnUDFo?=
 =?utf-8?B?RThGK3RmZGMvTDZmN3czdlJKbUh4ZUJqbmoxdjNLcHRMSXBwQUUvMVc0Zm5I?=
 =?utf-8?B?ZXZCU3ZyT2xHVDEwNytpWDBKOUl1TWJtYk1YWTFDVW5MdU1xaEhPajgxQlRE?=
 =?utf-8?B?MzFaOERFK3pweWhtQXNZT3ZpeWxUU01hTlZiVWQ3c1I1MVhNMHA3enFjYlpa?=
 =?utf-8?B?N0dnWnZTbjlWbThMYzdUZVlkMFBhYnlrMkJPQjNFSVo5TUlGMHBGS1RjRWly?=
 =?utf-8?B?cGpCSHpmZHBTdVZ3WDg3dmRFcytCa2JCdmNhdEtUR05teUswU1U0Q1JvN1Yw?=
 =?utf-8?B?WldlcTgrQUpTMlE5S2hKMlBOb1Jyd0gvM3NmT0MyTGswU0hMcE5LWWRubzJ3?=
 =?utf-8?B?ZGFFZjc3YUtFV1c5Z3djZW1VNXc1V2tEdGl5RTJwNXJsaUpjcFpSK2dRWTUz?=
 =?utf-8?B?WThtWjF3UWlqTnlBQWRoNmgvZG93a1hibk9JeTBlVVhtdGcrUkYrYml5Vko3?=
 =?utf-8?B?bE5makZ1bXROcUFxL1JzRHJpWEoycWE2Y0hTSmVKMDZ6b2pNd2MrN1NHVEhn?=
 =?utf-8?B?S2lmd012cVF0bDlid2czeFFwK25sb29QYlBDNC9HWnNUVE1mcDMydThzZzVM?=
 =?utf-8?B?S1ZNcDgrYkQyb2g5YlRNejBiZGg1V04rOVozZ1k2SDZjUWYrQmNGL0VmVndB?=
 =?utf-8?B?bFI2U3BwdEFOZWVlZUxVMjdKSnZuaVlLcUNaR3hVKytxUG5HclBtVFNQTDFE?=
 =?utf-8?B?aUxTTUtRb0UreUtvdkdGWTFCajlRcHJ5UGtCdllwcHVIL2JPSFdiS25FUWhG?=
 =?utf-8?B?THNvNGhtaHVtbWVDdUFHQVdQdWZ0Z3QxYWRpalFjamV3U2VqTmRlQUcxSUV4?=
 =?utf-8?B?WndxZWM5aDZSWFA5TVF6NWgzMDVBQVlUVFU3QjA0dW8rNUlWOG1IQ0hrcnFu?=
 =?utf-8?B?WlpXemhpaFRac3hOVG9ldWJsWHNSRFBjd0EzUFhCREg1a1lRVE5xTVM1cHdp?=
 =?utf-8?B?b1JOSmdGQlc2ZElWd25FRXV6TE45T3dRQTJpWmQ4aDhnblA3MWlORk5XSzNJ?=
 =?utf-8?B?NzlkVWs3K3VpTFFVM05mMnU0Y2I0L3hCbCtpRklpZ0trbTFwdVJETjNYY1No?=
 =?utf-8?B?MFlhdlNnN01tMXY1WWZ4UEcvaGg5Nmh6c2Y4TWZLNUwvOVRWbUJJVFpVOUhj?=
 =?utf-8?B?M2Z1ZzFDTnRrdmt4TUxnbUJObU40Q1RvNVNteENwZXFWc0dVcHRHUlB2RXhr?=
 =?utf-8?B?c3VJS0dLc3E3cTAvNzJMZkpPc3BvcTRJSytQcXFNSTlCZ09taEY2ak13M3BC?=
 =?utf-8?B?UlhkOFV1YmdIanBWOGI0OWJzd1kzQU93eUVyQnF3MkdnYy8vUVA5aGM4MVBG?=
 =?utf-8?B?YmVxZW5kdzV0QytIUGU3Qy9PMSt3K0k2Q2NURGVBd25DSG9jMCszcE1mbUVq?=
 =?utf-8?B?a0RBOVpZOGYyZXkyQ0c3SjVEc2xOSHdhN3NadGdBdmR5bGs3M2FlMklrU2Jl?=
 =?utf-8?B?NWFBV1ROeG5CMENiY1p2SVhBSDV0WTVyYzZIcWNjbm1ZaEc4OWVzT29mWDFq?=
 =?utf-8?B?WUFmZm9oYmpMaDU4STRadHI2Vy93VDJWOGFMd2phNFNlU2xpTlAybVRGTkxy?=
 =?utf-8?B?TVJHU3Y5a0ZSeExJUHZWRUJhT25paVNDZVdNZ29mOTRZTXhyZ2xPMUlKclNC?=
 =?utf-8?B?NWQxK0tIQW5vRXZlTTlzQVUvbStXQmJUcVJPWmJWRm1zN000c04zVWtZSDRr?=
 =?utf-8?B?aS85b2gycUo1WTJWZlRhQkRabXNPMGt1aU45ZjdxTVZ1R1Z4N0tlZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a210949f-815a-4ffe-04f4-08df4df96def
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB932075.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 09:16:19.7265
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qp6PpGs8X5Agi2UDbODOy/2NL5sq5xWqUlaTrqNySFqXuThW+QIsYgwvCJzt2CfJdvcO+xAcDcsKlM+7dHQcdw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB176581



On 29/11/2026 4:38, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 · Medium: 0 · Low: 2
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] The fix leaves the same bug in place a few lines further down
>    the same block of mlx4_load_one()…
> - [Low] The commit fixes a real, user-triggerable bug, but the message
>    does not describe its impact and has no Fixes: tag.
> - [Low] mlx4_load_one() now passes on the raw return value of
>    mlx4_check_dev_cap(), which is the private enum sentinel…
> 
> --
> 
> net/mlx4: fix error propagation in mlx4_load_one()
> 
> This patch assigns the return value of mlx4_check_dev_cap() to err at both
> call sites in mlx4_load_one(). Before this, the goto err_fw paths could
> return 0 left over from the previous successful command.
> 
>> If the helper return an error ,execution jumps to err_fw,but err may
>> still contain zero from the previous successful operation.
> 
> [Severity: Low]
> Could the commit message describe the user-visible impact, and could it
> carry a Fixes: tag?
> 
> Before this patch, the failure happens when the num_vfs module parameter
> requests 64 or more VFs in total on firmware without
> MLX4_DEV_CAP_FLAG2_80_VFS (for example CX2). mlx4_check_dev_cap() fails
> while err is still 0 from mlx4_QUERY_DEV_CAP().
> 
> mlx4_load_one() then runs the full err_fw unwind and returns 0, and
> __mlx4_init_one() and mlx4_restart_one_up() treat the device as loaded.
> 
> The unchecked call appears to come from:
> 
> Fixes: de966c592802 ("net/mlx4_core: Support more than 64 VFs")
> 

Please address.

>> diff --git a/drivers/net/ethernet/mellanox/mlx4/main.c b/drivers/net/ethernet/mellanox/mlx4/main.c
>> index 036135df23bf1..9d89721077c94 100644
>> --- a/drivers/net/ethernet/mellanox/mlx4/main.c
>> +++ b/drivers/net/ethernet/mellanox/mlx4/main.c
>> @@ -3505,7 +3505,8 @@ static int mlx4_load_one(struct pci_dev *pdev, int pci_dev_data,
>>   				goto err_fw;
>>   			}
>>   
>> -			if (mlx4_check_dev_cap(dev, dev_cap, nvfs))
>> +			err = mlx4_check_dev_cap(dev, dev_cap, nvfs);
>> +			if (err)
>>   				goto err_fw;
> 
> [Severity: Low]
> Which value gets propagated here? mlx4_check_dev_cap() returns a private
> enum sentinel, not an errno:
> 
> enum {
> 	MLX4_DEV_CAP_CHECK_NUM_VFS_ABOVE_64 = -1,
> };
> 
> With this change mlx4_load_one() returns -1. __mlx4_init_one() passes that
> to the PCI core as the probe result, and mlx4_restart_one_up() returns it
> up the devlink reload path. Both will report -EPERM ("Operation not
> permitted") for what is really an invalid VF configuration. The same
> applies to the second call site in the legacy-mode branch.
> 
> Other configuration errors in mlx4_load_one() use -EINVAL, such as the
> "Trying to configure VFs on port 2" check.
> 
> Would it be better for mlx4_check_dev_cap() to return -EINVAL, or for the
> call sites to set err = -EINVAL?
> 

Please address.

>>   
>>   			if (!(dev_cap->flags2 & MLX4_DEV_CAP_FLAG2_SYS_EQS)) {
> 
> [Severity: High]
> Is the same problem still present a few lines further down in this block?
> Once mlx4_check_dev_cap() succeeds, err is 0. The invalid SRIOV state
> check then jumps to err_sriov without setting err:
> 
> drivers/net/ethernet/mellanox/mlx4/main.c:mlx4_load_one() {
>      ...
> 				dev->flags = dev_flags;
> 				if (!SRIOV_VALID_STATE(dev->flags)) {
> 					mlx4_err(dev, "Invalid SRIOV state\n");
> 					goto err_sriov;
> 				}
>      ...
> }
> 
> This state looks reachable. mlx4_enable_sriov() starts from
> dev_flags = dev->flags. If kzalloc_objs() for dev->dev_vfs fails, it
> exits through:
> 
> disable_sriov:
> 	atomic_dec(&pf_loading);
> free_mem:
> 	dev->persist->num_vfs = 0;
> 	kfree(dev->dev_vfs);
> 	dev->dev_vfs = NULL;
> 	return dev_flags & ~MLX4_FLAG_MASTER;
> 
> Suppose dev->flags already had MLX4_FLAG_SRIOV (existing_vfs != 0, or the
> reset_flow path). Then this returns SRIOV set and MASTER cleared, so
> SRIOV_VALID_STATE() is false.
> 
> The err_sriov unwind then tears everything down, including
> mlx4_adev_cleanup(), and mlx4_load_one() returns 0. __mlx4_init_one()
> takes its success path:
> 
> 	err = mlx4_load_one(pdev, pci_dev_data, total_vfs, nvfs, priv, 0);
> 	if (err)
> 		goto err_catas;
> 
> 	return 0;
> 
> On the reload path, mlx4_restart_one_up() would also continue into
> restore_current_port_types() on the torn-down device.
> 
> priv->removed stays 0. Can a later mlx4_unload_one() then run the teardown
> a second time, including a second kfree(priv->adev) and ida_free() in
> mlx4_adev_cleanup()?
> 
> The matching check in the SYS_EQS path already sets err:
> 
> 		if (!SRIOV_VALID_STATE(dev->flags)) {
> 			mlx4_err(dev, "Invalid SRIOV state\n");
> 			err = -EINVAL;
> 			goto err_close;
> 		}
> 
> Should the non-SYS_EQS check also set err = -EINVAL before the
> goto err_sriov?
> 
> [ ... ]
> 

It can be a separate patch, as it has a different Fixes tag:

Fixes: 7ae0e400cd93 ("net/mlx4_core: Flexible (asymmetric) allocation of 
EQs and MSI-X vectors for PF/VFs")

Please target net branch in your V2.


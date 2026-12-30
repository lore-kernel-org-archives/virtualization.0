Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798646894;
	b=TdBHtWfTRkAZszW0djHIKvvsYeQolukLgp7CUnY950NE3iXuAyggbPi57WKjyImupDyP
	 lkBnueTxSoRv6ncFJ/xwWI7CUUkT6ZD9ufYkcrtFXql/L/k0/wcbdoDW4FXi1nv7qyELj
	 7H1EM3X7XxvZnzIz4Inh6wdnG1hT5B79Q1adbp/kuIb2c61Ko0T8Mnn5ulssGR5+zI/Hm
	 8zzQhK1toANlnaDHOR9B0WoI4nwsatjaDmYRKXM/pxjRI0Wzt2OcSLM+U0JAYUVEbJkir
	 jaX87/hYN/VvFgIh7fF+ADBYWbCbGOJN4+TaUtaYDP5SKeq/7IBnHqVc8na/X4ALZXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646894;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info;
	bh=OJEQPJlpRIrw06+QeLJZ9Y5HKCTZ+XGHcdU6aEatNSs=;
	b=zgtMHLNvYDaPrnChafMfijH+7azTQGGyAzis+ilMMMY+f6iWSsm8nAhM0GfDIIYhh1xB
	 Z2pxINQANhXBmkaECbxpVjxjAp3aI8XMvPhxLFcA0kz4gKMDN33A/FvWQu7Tqx0MW6Zy/
	 9/Q43s+JJPxbFfx+nAs9iFOE0zwmSm0I4e2xrS4A+QoTYcRmYv/xwBob1rxYkzE0AFVFU
	 Ytkqz/k1vlhLf+U5oVYReswbhv1XEofu0P/ByN5isbuGDbpSCuimnXlxnNf1pXhxyOPDo
	 P15up8EATpA9GBZAalwoKZoy6bA/ZjR454nuMijMrO1AHJ9jsuQ4I9jVjaNyjY0t5iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=eJlLTrlu;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=y6Z9CZyk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86995606A31F
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 16:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86995606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=eJlLTrlu;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=y6Z9CZyk
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUC75bI2320572;
	Wed, 30 Dec 2026 16:08:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=OJEQPJlpRIrw06+QeLJZ9Y5HKCTZ+XGHcdU6aEatNSs=; b=
	eJlLTrlu1EMcI5cveeKOEv6qVJQrBEChzC/8E8kt020zCqOeo8WfL9ajVwPAsRaC
	mkjRWL41XMB+BvRXx9+Rob79BqbLyTtUbRZ+F5rqk+dkS9Rk6tUXuv3nUyc9r7NE
	43bSgM0O44+QU2E3VJLE/khwSxv2obldcyllxwTBBtP+JCHzmNW7jj0Om/noMrw7
	HCTzL/Ah8A+dtXehGgYVdlA5sTM9fEjg6W0LQBsFnhulUeoi6dlSuTddQg8x72fI
	X0yz2ueDXsswSzGKVV5BihMpfcdvjBmVCo2b/Or5T65oxj5o0JZ3AMrPmMkm7GsF
	i5tPZ1+yWIihvcnZ+uIEag==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jt45y3tr8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Wed, 30 Dec 2026 16:08:04 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUDA74X1592674;
	Wed, 30 Dec 2026 16:08:04 GMT
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010061.outbound.protection.outlook.com [52.101.85.61])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jvyykp3ts-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Wed, 30 Dec 2026 16:08:04 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h27MbtK2SG+X2mjHv0ekQAm0QWaXuFBtzUr9VX4AS6dEphTlBnNUuW36/aWv8nPk2YHRDNBkMKsr8+73gv3NLABeZ10gwdcWPXhCZgfwhRYO0rY0F5XEUz2/fgZIzxnjXFC+bc7lnKYt29ffsz5p8aZTsQNtfCdkvx9jXQlk+fnJCwowcl7M2GOWHJQj7JaitR7xjZbxmHbBPH3DvFYt2YCnRQSXr8bprFlXQLYVoHh7ElrZDNCo/YZ2hJcgAtsYWx1Koi7rrxuEQzQ+s5gMaO05FecPRZ+AuIH15fEMlJyhUSqUIgbgMBqPqmfYmlmPyGgr1k8Crzgdd2mxUY52dA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OJEQPJlpRIrw06+QeLJZ9Y5HKCTZ+XGHcdU6aEatNSs=;
 b=US5nCg6wzhpIJXnfB+y/Wlo2RnW/avkkMOBJYKf4HoAkxWN5IYgtaA7/0TCkbMTozdgTqUxROrNIZ3FS6reo9aWQXWo82BTIzpb6qO6y8hE4rZqYicS8NZD+nyskGRexeRrb+hyW3CchTLiHl1946jtmwTXuzwv4PMcpciC/swMGYNruCq/G7S3i0L0/DxM+dbNzhEgZUM5Y/rd0eB7cagKnmvqSqutxa667mnBYWqh6ljyDDH4THgabtb3kUKixgip01FUlRuOAxmOBJyVttUWrluaeQM09DVGLf3q5vapk7d7CHn7+gfmggNqNxT/vPsiVT7C38FALONaZPfhylQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OJEQPJlpRIrw06+QeLJZ9Y5HKCTZ+XGHcdU6aEatNSs=;
 b=y6Z9CZykaiIuQQDI6Gc6VVRz5KUEu0tOxNPOGca8GGWDtpc51rPikySsjF4A/f8YQJxDBBCW4JzeFrvZfo1x/TUin/MLOHEdGYuIFcjZ6TmwB78F1q9Ie6hXSTUVO+THpXlEA5irtQBqc8PzQtd9sZMJhpTc7B1FxorfL4i2SpU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com (2603:10b6:a03:3ee::16)
 by CO1PR10MB4659.namprd10.prod.outlook.com (2603:10b6:303:6c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Wed, 30 Dec
 2026 16:08:00 +0000
Received: from SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a]) by SJ0PR10MB5834.namprd10.prod.outlook.com
 ([fe80::2444:1d33:3ce:d83a%5]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 16:08:00 +0000
Message-ID: <e61e31c2-1248-4e2f-8be0-396548e78c58@oracle.com>
Date: Wed, 30 Dec 2026 21:37:51 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] selftests: virtio_net: require a random MAC after
 feature filtering
To: netdev-bot+sashiko@kernel.org
Cc: mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com,
        xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        shuah@kernel.org, jiri@resnulli.us, petrm@nvidia.com,
        netdev@vger.kernel.org, virtualization@lists.linux.dev,
        linux-kselftest@vger.kernel.org
References: <20261226200121.1605345-1-harshit.m.mogalapalli@oracle.com>
 <179864305487.2435140.2427696058292574455@kernel.org>
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Content-Language: en-US
In-Reply-To: <179864305487.2435140.2427696058292574455@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PNYPR01CA0057.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:2b5::8) To SJ0PR10MB5834.namprd10.prod.outlook.com
 (2603:10b6:a03:3ee::16)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR10MB5834:EE_|CO1PR10MB4659:EE_
X-MS-Office365-Filtering-Correlation-Id: 3e9d9ac1-61c1-4932-78ef-08df668f1378
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|1800799024|23010399003|366016|7416014|376014|18002099003|22082099003|10067099003|261028144727099003|261009223027099003|261102123227099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261021121427099003|6133799003|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	Zc0g7yQVcwOqK3FAWj3e6wjJUfBuoWzOOsN2vKodyM0GuOyHNFgTN+7c7wm2lVDRND4B7ijzzYm652zssw7PAIOgdEjXZNhjVWWjdiXgY2/s9eo7EMLDW2LiYThihPGflufHbqhaGuBNmBVtNJCOyNgHteOg/U1El3eKKMDRF+eDVJUy2Sy2xOdkimcQKts4xMv0BsJY9L3//UNLNWN6qy6zdOQ0RfVP9hMrVewWGz5eVE3bRcckjlUit4arCa6Aoy0ETkoSUXwqPbZzSC3+whTBUK5Dp2fnnsWFEa1s6WSM7YEP1gVDiHyBqvl8wlr2/gi7e5k1mEKJvJaX1qV3iZP6iR7oz9l1mx4+ElXvpd9Hf0hVzKwd3oJTkJkDHD0+9deWqCugjJSO7pe8vIOrYSdJvrvQc4nuPahBHpErVTepjE4nNk7Yty2oyBkHQoxhKrhB+obTr1q/Pb9R+VxNddgpnItZ6CnkvsQiKj4ZG/EYCf7mKuZVatcd93aSBN3ZE1dJZXN+32VxvFf75qlI382rgO9ywLB7KT4n8yiUmtMss4mDlB8w6+52xUAjK3ahbb+AoGJBSs87ApgoU1uK3xx+zUAsInoG8MnmBMpXnUR6B6l3vE2WJwv1BsLJkIeo
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR10MB5834.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(366016)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261028144727099003)(261009223027099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261021121427099003)(6133799003)(4143699003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?K1BkVWVLUHkrb0g1YUtFR1B2UmsrdHJCeTM3YVNsZHZFajJORndPeDFIOVJv?=
 =?utf-8?B?eFcwbm9ESDJlR2RCdmVIMmxrWVBNd1JlTVNhb0dkdUorSnpwTUY2NGwwNFJ6?=
 =?utf-8?B?dnVIa0EzL1NCYXhtZXYvNFB0cFFDZm1VM1haN3hkZ2xJS1NUaUsxNEU5dzNu?=
 =?utf-8?B?d1R6VFg5UnIrR0FMajJOOWNrTEFxVzk3RVVzVkFqSXI3alRuL0J2SDFGRzE5?=
 =?utf-8?B?UHU5OGdXTnVKMy9Weno1YU1VdTBWdnlRMEJyMndIdm5lak9YZSt4eUlEYWds?=
 =?utf-8?B?ZzMyRVBDZ1c0dG1Zcng5eU13eldlaWdMYXNuemxWNnFpY0NIMW9vdW4xSVlQ?=
 =?utf-8?B?MS8vOExsaHVtd0VVMmZBWnV0bm9ZcHZWSjlGbTRaRjFxQVMwM0N0VllJdUVz?=
 =?utf-8?B?QkZiUHQzdnVDM2l3eWFiWFNydkNrK3RGU28vSHZwWTZNd1kxOFNyV3FqSEhC?=
 =?utf-8?B?bVR2SU9aWE01TURUcVJWTVkxdjVwS2F5K0orbGRrb1FNSWowN21IWElHeUN6?=
 =?utf-8?B?Vit4MWdOLzFVQW12Z0w3SEdBQ2JscHhwcWt5bld2a0Z3SHJRVTdjQUN2elNJ?=
 =?utf-8?B?MFVoT1hjR0dwY1BNVkJsdkFlYURHZ3RVb0g2TXM0Z0RVakx6aHp3S0tIUmtn?=
 =?utf-8?B?V1N1djk2YlZKY1FERHllVGUvb3FicURoWWRxSkc2ZmRYck1COFpVSnRlUmZI?=
 =?utf-8?B?UjlNejl5ZnZPZ3pIcDVqalZLemhGN1JLWGs5MS9LQ1lGK09TYk9PcTIvNUk0?=
 =?utf-8?B?MjMwREVhM3NhUmhSdkVkcmZPdElSOG42OEpMcGdGL2hSOFZucHZ2Vm56WHl2?=
 =?utf-8?B?dGh2RzRBQ3kyVHBlMEZDTDZBLzF5amIvNTVUNktBTk4xc2NiSHNTc2pOMnhU?=
 =?utf-8?B?czFNSDQyRG04UlhiUTYzL012UGVYYXhlYlk4SHk1dlpHNzQyYjkwZ3dpVWNs?=
 =?utf-8?B?QTYwMzN6TXJONG5GT1Zad3lQdnNZOGZQSWxMczVDeXZJR2s4SzdQK2NmUFQ2?=
 =?utf-8?B?OW5NYytkQ1BWTUhiNHFUM2RKUlRqUXZBVEhEV0hOQjV1TldVRURsK0gxdGxC?=
 =?utf-8?B?R2M1dnlZRGZ3NGdXay91L0lPLzNKYU5xTzBsbkN2a0hzM1NHcGFCTWlvTjg3?=
 =?utf-8?B?UHp0VnA0VGZnbEE1UnNySUlJdE85cVNOVU56YzRSRlpsQkJqRUtkRy9jb0Fs?=
 =?utf-8?B?WnZ0YS9HOU4wOWl1VjF5bEtmWGQ3eGxza1k3SkQ1NTh0MGpyZGM4ZkxGWmZH?=
 =?utf-8?B?Z0doTUlGZFVabVNLTGJUcE1VV3NjbVpycnBibDJPbWMyYkh4ZHBTaU9Kemlx?=
 =?utf-8?B?cUFqTm8vOS83bEs0TzNSRC9GVDAwT05WUjZUYm5XU2dBeTI4TzJtVlBFZ1Nk?=
 =?utf-8?B?WElsYlkzVTFGZXdsdFdDSlpSam1LeXlkbWNJYjJuTUxnNjdJSGMxa0YzMXNj?=
 =?utf-8?B?aFRiK2YvOHcxcXhtRnlvVzBYYTMyOHB4RU41bTltcGY3VHF2VkpRcWQvUFhl?=
 =?utf-8?B?aWdVZUNhR0ZDTnI0c1IvajI2VVR1QVJUdWJWdlZ0OG91L1h5N1B2bjVHdFph?=
 =?utf-8?B?Zy9pdUpnSjAvSU1kL1dpbVFhMEpGbDI4MWlzNEpUV0hpdEU5WGE0STdySnZO?=
 =?utf-8?B?ald4ZjdzU1NMUFFEUWNxMUk3cjl0bU1iWTRscDgvYjJ1NVZscWFzeHByT1RD?=
 =?utf-8?B?YXJjaStNYW5pSlZDbkUrRFlPMGdaSWVaS1JPaGg4UmxzWmhldkZ2anZoS1Vs?=
 =?utf-8?B?TVV6eVJhTEJCZ05TMUtvZ0J6Tit6ZERrNHZ2MzE0dGkwSjJyQU9SaEFjdm15?=
 =?utf-8?B?aWczU1NTcklpNUdLY3UxOFhOcEJ4a0pLMFlSaGpvNXdsaTlPYkdFQlBZUmcx?=
 =?utf-8?B?Vkp1TzBWcDQxbC9BSWtTdEZDK0VlbkdMMnVoZDdoTGI5clprTGp6K2EvbDdD?=
 =?utf-8?B?NTU3eWRoZndMV0I5QXM5dUthVzFOZmwwZU1CMzIzdkVtNTB0bDdGeWdYYVE3?=
 =?utf-8?B?VXVFeVErQzVWS0VoQ0FNSlpBam5aODF4N25ZaGVCUnlHOTBKUm5mRnh5WU1I?=
 =?utf-8?B?cmJHV3VZSUlrWU81bWJtMGNaaHk3aVY1ZXZlOHhNOTAwR3VKRHFDQ3R4cHZa?=
 =?utf-8?B?a1dybkZSUGtEZHNnRW1TdUdzYm1LOXVRUDhqTS9sWG5SMnJ1OWl5K2hVTXp6?=
 =?utf-8?B?MWZNaVdKUGlXa2k1eHpuMkgwbE1vcW5LVE5NQzZMWVVTaVVpcDdMTTByMkVi?=
 =?utf-8?B?TldDazh1ZkhXSzA2VUFoZzUwTFN2QzBxeGE1d0NNcjcwUUZHOVhtZVNqMVA2?=
 =?utf-8?B?ZVhLTnV3ZlpPcVJLWVVkU29GVVI4L285bklTK2dFZmRFQ2s3d1VYVE1uYlhx?=
 =?utf-8?Q?8LwGa5WvNDaCU2MA3Ehf0wNnmSfS/fLbNSibL?=
X-Exchange-RoutingPolicyChecked:
	nXGEuxHSFA5YLvBkcovYm1Ny53cl8K8DtL921xjrKnChiPoNOCO8UBnck8tLD/ti8nFaTpdW6JwctUE1sIkTAYNpZVyYTh1g1FeJEc0iZ8Gv0hax4TO64UKXa7Q4+eO1jnXU97m4MxPGr0C/yI5NQIqFozbH9072i1N3hcVeSqy4IY39+sr3FOFD4IJ9PxzkkgYc3CcEN5TfWLrYbVwIfdE5jw91cWGA4hMl0C2UMEOSJKFsMKY8GJY+k8DA+XBANu13Yt980jw3JUMNZD/JcKVDupa3XD5H1OpRsArW/+8E9Wcl7AfrW8pih0b40lYA+TMECuVU3286D6AsSJ82PA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	Gg135jaZtPewsqpB6MN399XrDMOxhOwBN0Md6RDPD7pKGSSfdmwZafyCZ64LCTigA3aSAeeR9xNVmXcKItwkwiXfs0ufULDOwIi5At31D3pARHfIsnbPe4tJ/shNFdGuRjaGuE0FVkgAszqrYe4uD4WPxzbzv6EqKSVnoc0go1SkgFczU98HrV6059OYssITDUbAhF1Xd09J18OqRLUdeAdHgNxwOAeFdr3EMmnI04RB8nsagaGmaLZLiUWAAkYnLLvFYjJtDs8wOcTtXSZfLPRudAFd1gWK30OFIm61IUuU7YYT9QuGmIepnQGkapDegD+tETugvT3o6bhsDHrWOy/aKwtWty2QFxDRgt5i+kvSJvR6FdwbsyPp8h81gNMLxyqH7rIWrD5isT0nlw61WSt/uAL0EPA1K/2wWre0ef3Z9Vjr2pa00dC1Iid0825SlI518fRCcroW9EdyEgZ3r2FFXMAVcksO9rBNRGxv13FUYDet/Rmx9C3c+cqOVPn3JKeik4iKu0tFuUXzjmt7zMfBTPEYpJr3uJscuSh3gez4v+XWzJ8TGkXesNXKa+fJsj/bOXiPAKMjEb8MnzUWemdL/ZiJeeoJk3uw+RczefA=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e9d9ac1-61c1-4932-78ef-08df668f1378
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB5834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 16:08:00.4404
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BMYuWocUlGGugQc0ZyIN4LdlYcLtU+35X1jqBuyLwGRNPP6ensSXQtqSXyu5yPFX3jPJpDKoml8iL6BLhPDJdzV4Lrs4+H+/taxWj2e7Y3160xWw+5yVYTKS06UoixFK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR10MB4659
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_03,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 mlxlogscore=999 adultscore=0 spamscore=0 bulkscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300061
X-Authority-Analysis: v=2.4 cv=O7asLx9W c=1 sm=1 tr=0 ts=6b352c64 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=RD47p0oAkeU5bO7t-o6f:22 a=VwQbUJbxAAAA:8
 a=yPCof4ZbAAAA:8 a=jKKKBgWFRTnuwlqNx-UA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=WmVTiCyuxqgg3mnwYu6p:22
X-Proofpoint-ORIG-GUID: TJyx1yzkfG6l2sgxGM4lUH-LPK_tNdws
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2MiBTYWx0ZWRfXxSC2S2oOadVg
 LC0BXfPejtZfJf84/cbMEDBmeIyQ9QhKDTKfdE85r3UyCjAhgsbgTBDg7y5k7PjhJRpR6uzoqk9
 CjGlmf3jCdydbK9FXPCFwvuljCVSyjO+kRn0lyFPivrOj8wtxij6DB66CjzynEgQnj8gZxPYTZE
 DMwUZrPNCE+NrLR4W+kV0XTesv4jiqMGMhcyr+TTZmZXuNvQMCp2ltj7r5WxyeHOkiqlMqWDgxT
 x/LAG3aKADPwrShMhL7VIx/jNfJ5rPfAdGKtohBCUgJWMKaw8qHDQl9qciCYtmNSuOL8aeJDqAB
 dHWOmcu9UdqAufleYcwI/MuJM/y+z7OSVDVtvlglRwN0hop0uXI+FKKBLvBnPPlWnlb7vwHoIMu
 AY4JnJ412qq1xVN0E3WdaKSK3PKAmu7/CSHVIjvA3qeGxsSsMNacPYY5Z6kNVpydE/y3Nwl0ca/
 OIiIanHKi8ul3NseKEA==
X-Proofpoint-GUID: TJyx1yzkfG6l2sgxGM4lUH-LPK_tNdws
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2MiBTYWx0ZWRfX9ydb18fo6G1I
 euZKdBZZyt9QD2x3yY4NAAXAShaccMazCadnGrxEPh4tGVqPrX3Ic5Q2zkccNzR0aRJqnIIBFnk
 iN7RY9KB+X21x48I2OWtNAmzXeShYpKQWoZ5kE+1JJO1bMQ/4qd4

Hi.

On 30/12/26 8:34 pm, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 (1) · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] f_mac_test() in
>    tools/testing/selftests/drivers/net/virtio_net/basic_features.sh…
> 
> Pre-existing issues:
> - [Medium] This problem wasn't introduced by this patch, but f_mac_test()
>    in tools/testing/selftests/drivers/net/virtio_net/basic_features.sh…
> 
> --
> 
> selftests: virtio_net: require a random MAC after feature filtering
> 
> This commit makes f_mac_test() require addr_assign_type to be exactly 1
> (NET_ADDR_RANDOM) on both interfaces after VIRTIO_NET_F_MAC is filtered out.
> The previous check only verified that the value contained no zero, so it also
> passed for NET_ADDR_SET (3) and for an unreadable attribute.
> 
>> diff --git a/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh b/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh
>> index cf8cf816ed48c..ec0bbe90b0eff 100755
>> --- a/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh
>> +++ b/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh
>> @@ -72,10 +72,10 @@ f_mac_test()
>>   	virtio_filter_feature_add $h2 $VIRTIO_NET_F_MAC
>>   	setup_prepare
>>   
>> -	grep -q 0 /sys/class/net/$h1/addr_assign_type
>> -	check_fail $? "Permanent address assign type for $h1 is set when F_MAC feature is filtered"
>> -	grep -q 0 /sys/class/net/$h2/addr_assign_type
>> -	check_fail $? "Permanent address assign type for $h2 is set when F_MAC feature is filtered"
>> +	grep -qx 1 /sys/class/net/$h1/addr_assign_type
>> +	check_err $? "Random address assign type for $h1 is not set when F_MAC feature is filtered"
> 
> [Severity: Medium]
> Can this check in f_mac_test() fail on hosts where udev applies
> MACAddressPolicy=persistent, even though virtio_net behaved correctly?
> 

This issue is addressed in v2 already: 
https://lore.kernel.org/all/20261228053828.1970602-1-harshit.m.mogalapalli@oracle.com/


> setup_prepare() rebinds both devices, which registers new netdevs. With
> VIRTIO_NET_F_MAC filtered, virtnet_probe() calls eth_hw_addr_random() and
> addr_assign_type becomes 1, as the test expects.
> 
> If udev then replaces the random MAC with a generated persistent one, the
> value is overwritten:
> 
> net/core/dev.c:netif_set_mac_address() {
>      ...
> 	dev->addr_assign_type = NET_ADDR_SET;
>      ...
> }
> 
> The grep then reads 3 and the test reports a failure. The old check accepted
> both 1 and 3, so this failure would be new. The same applies to the $h2 check
> below.
> 
> setup_prepare() only calls wait_for_dev(), which polls until the link exists,
> so the result could also depend on whether udev runs before the grep.
> 
> Another selftest, arp_ndisc_evict_nocarrier.sh, already hints at this policy
> when it fails:
> 
>          echo "failed; is the system using MACAddressPolicy=persistent ?"
> 
> Could the test prevent the userspace override, or report NET_ADDR_SET
> separately, for example as a skip? Adding only udevadm settle would not seem
> to help, since it would make the value 3 more consistent under this policy.
> 
>> +	grep -qx 1 /sys/class/net/$h2/addr_assign_type
>> +	check_err $? "Random address assign type for $h2 is not set when F_MAC feature is filtered"
> 
> [Severity: Medium]
> This is a pre-existing issue and was not introduced by this patch, but should
> the second prerequisite check earlier in f_mac_test() be passing $h2?
> 

This is already addressed here: 
https://lore.kernel.org/all/20261226194441.1603231-1-harshit.m.mogalapalli@oracle.com/

> tools/testing/selftests/drivers/net/virtio_net/basic_features.sh:f_mac_test()
> 
> 	virtio_feature_present $h1 $VIRTIO_NET_F_MAC
> 	if [ $? -ne 0 ]; then
> 		log_test_skip "$test_name" "Device $h1 is missing feature $VIRTIO_NET_F_MAC."
> 		return 0
> 	fi
> 	virtio_feature_present $h1 $VIRTIO_NET_F_MAC
> 	if [ $? -ne 0 ]; then
> 		log_test_skip "$test_name" "Device $h2 is missing feature $VIRTIO_NET_F_MAC."
> 		return 0
> 	fi
> 
> Both calls pass $h1, while the second skip message names $h2.
> virtio_feature_present() only reads device_features for the device it is
> given, so support on $h2 is never checked.
> 
> If $h1 offers VIRTIO_NET_F_MAC and $h2 does not, virtnet_probe() gives $h2 a
> random MAC even without filtering. The test then fails here instead of
> skipping:
> 
> 	grep -q 0 /sys/class/net/$h2/addr_assign_type
> 	check_err $? "Permanent address assign type for $h2 is not set"
> 
> In that setup, the new random address check on $h2 also could not show that
> the filter had any effect.

thanks,
Harshit
> 


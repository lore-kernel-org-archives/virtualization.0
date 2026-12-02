Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796234310;
	b=XGUrE514fyqqq/auVpHOUllwUZwL5T3SmB+XUoc8JwanUIRXcM1RcrVa+7xrjRLTyp18
	 zReNWE5LbmwnBtgbZg72783yNlbjIKK4IjYjkKqO77PHTweSTgOdwY1N5oNfCsIhdf5kq
	 U7Qr1xYylui4pcwvpyPDf9y6a5k3VMcjUMOxzWvS0HdtNOObpZSBUqx2/hZspnLKzLhfg
	 FoQWaf59I98D+zXnA2OybZa5a293Zijkx4LQksIOR4/ivyM6LGz37gJU0Z8hM49IV/Xrt
	 lMZJzNbQCgKi7/pTXE5mWrXoHMI3nEl1Aos0P93m7sL1p1a3XcbC3eDt7T4lN82RnfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234310;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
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
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis;
	bh=WKiaWBPD5+XuvRA6eWbYyUfs60sR//s6FFruUanTAJk=;
	b=JdbQVGvUv2J5O8agz1KlmclUSh7mT5xqQ/L2vHIfK9/HOjR6wais6xJXb7LsDqyoGeJc
	 GfpbLA83ODlj2FqVSTGtfWkwd/grD+/hZT6P3h5OQCg2VSUolCXNPhTMa45hkHGZnrNqB
	 kerNwasDbZrlt1tV9mLndXvzCzT0vyH8ZeYRDrrq7iNDNpSpd9NFH+Znx9TSqXaiq94Q+
	 pHJTPueZr+8GdWqBNVU4CgoDXShwreQrtMXFq12yk2H1+vB1QJz4G9UrzDVZdePZPqYJK
	 nxGKSXglvMZfmOYZIBzJQJnRPfwmtm1xblYLEzkBBJIzWdsYSMVLDD8FOs+MhYuQbVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=0aWQIlHK;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b="zHRTdCU/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B58B0606A32C
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 17:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B58B0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=0aWQIlHK;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=zHRTdCU/
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2Etd6E3602922;
	Wed, 2 Dec 2026 17:58:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=WKiaWBPD5+XuvRA6eWbYyUfs60sR//s6FFruUanTAJk=; b=
	0aWQIlHKQMjZgOaueN4gRhbanBRlL7jFx9iBaOHTNvF/RoI9UKEWCkB2qbnF68Gc
	Jknrz5RPpe3M23YrNx5lrKBznkPBj+oQOqP+8ujil88rQcdRPBK7l1adPgulqzDx
	Oou0c+bxsNAt9dgzPTCXAQyrwTjRPNZDmSn3QmuLBIkgCjdRZqy04TNwrptgA3yJ
	tAaq34IQDVmqP+dyI79/D2l1N/CFbPF59chiuJW1g1CbwO8LDxFr6WC1N+Ymeg0G
	1zZiv6l1wbcozpkVBb4pSG01oRcePkEp7AloPnVJ6WJt5k6kq3jphE7uymtPwY0L
	7+lqBMOmoWfiafGA46dcvg==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4ja82ehbk5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Wed, 02 Dec 2026 17:58:25 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2HY06Q1257347;
	Wed, 2 Dec 2026 17:58:25 GMT
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010043.outbound.protection.outlook.com [52.101.56.43])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4japjv4kg8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Wed, 02 Dec 2026 17:58:25 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mWg1hGR5IvA/8+4xTXVoaQxj+dU7XLo6IP6av594XS9pXIKyeVu51hn0KKP/uIhqxoiMjXjIjxSQXOvkIliaPSBp2ZKLkWSJqkuNLLZ7/rLvzEA7zOazwjEIb54MU4Eg8woRKAU74Ks7mHIaNtfg7WkicjRl3fWVxYoSOLut0cb89NijTvA88gmzS/dUn/n3xnM7cxZVU7xDkrGk2iHmJ80YBx65qk5knLT0PXlCfSX4FqY6Q2h5ofmnz22PhGJqO0slj2yvdvsdtjf2FjNYN8qD207W0yh6wEWXVv9QddqilqQOKVjkSt9PZXbEBKcMeLNuaS4GHKqNLLFLU9FqTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WKiaWBPD5+XuvRA6eWbYyUfs60sR//s6FFruUanTAJk=;
 b=qZN0yzmsPHzkEQ31Gj4RotAvzUDsDqJeY/Pu3of7/cJYNxVQ7Na2RLz5D1Nb/aLOSfhcu9/RN07+tZzqGytJzRsPITNTgaRcKX4d2gJK9M86YVOF2kbz0Hb+sSVmVfWlPvEw23gHh6Nzu2e6Jn7FC9uxFNz8qDmnTTzeRxEOqUs+MhqVHl/4vpdu8ZvtDe4Jn3+N3VEk58f6SytRdyZSqgtbkxK87BO2jon8J5haK50rHq5El+fxQ1undbY5laisjvm62gD60B9dg1TakCa0nNZIynkaija4Cspw9UhaVnVGN4akJ5TuoS/Se3KtlnaA4sXdv4lnwpQSUU5SYLMRrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WKiaWBPD5+XuvRA6eWbYyUfs60sR//s6FFruUanTAJk=;
 b=zHRTdCU/VOXQ4IN8TuP5gwZR85HyfN6GlwQ9K9MGLFkBDAxk5dxQ9qswv/tVs7UGLRDUIin6pft5x/RI84lpX9ie7gOK36NkWHC1FMuhQIb38yJIzGepsMHmqEPJfnqrY2n06Fa9f2PvX//FwDzS6meUc3hWETfEE4WOn5MGpcQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from CO1PR10MB5506.namprd10.prod.outlook.com (2603:10b6:303:161::7)
 by SN7PR10MB6979.namprd10.prod.outlook.com (2603:10b6:806:328::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 17:58:17 +0000
Received: from CO1PR10MB5506.namprd10.prod.outlook.com
 ([fe80::da72:a0a9:5f18:cda4]) by CO1PR10MB5506.namprd10.prod.outlook.com
 ([fe80::da72:a0a9:5f18:cda4%6]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 17:58:15 +0000
Message-ID: <70e8959e-6102-4ef9-98da-ce8fc84f6739@oracle.com>
Date: Wed, 2 Dec 2026 09:58:12 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] vhost: reject used ring batches larger than the ring
To: "Michael S. Tsirkin" <mst@redhat.com>, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org, Seohyeon Maeng <bioloidgp@gmail.com>,
        minki@morningstarsec.dev, YanXin Li <fadouse@pm.me>,
        Jason Wang <jasowangio@gmail.com>,
        =?UTF-8?Q?Eugenio_P=C3=A9rez?=
 <eperezma@redhat.com>,
        "David S. Miller" <davem@davemloft.net>,
        Linfeng Sun <linfeng.sun.dev@gmail.com>, kvm@vger.kernel.org,
        virtualization@lists.linux.dev, netdev@vger.kernel.org
References: <66327153423e98bd10778bac1f29c26ba633e02a.1796163071.git.mst@redhat.com>
Content-Language: en-US
From: Dongli Zhang <dongli.zhang@oracle.com>
In-Reply-To: <66327153423e98bd10778bac1f29c26ba633e02a.1796163071.git.mst@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SA1PR03CA0014.namprd03.prod.outlook.com
 (2603:10b6:806:2d3::10) To CO1PR10MB5506.namprd10.prod.outlook.com
 (2603:10b6:303:161::7)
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
X-MS-TrafficTypeDiagnostic: CO1PR10MB5506:EE_|SN7PR10MB6979:EE_
X-MS-Office365-Filtering-Correlation-Id: 990dcb28-6a24-4636-d1f8-08df509dd6aa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|7416014|261009223027099003|18002099003|22082099003|10067099003|56012099006|261026121527099003|261102123227099003|261022105027099003|261028144727099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	06vY3UCUb/z0kIXoRjp2T9j4J+J3YiyaiIgZaURuxIbnA3g7VLadeddMpxmH3wqRqUEYTZPYIfAGPwHhVQCmcHmENYKYXOHCEGZ2ZHFPTFknPQSkaUwd6V6xT3mpRQJJeRTq/JHXVqocMqRND3rJBkWupDuBW/zTOcan/sNMi3Qq6jZm3OkQ7js67YuuYeKRWZg54Mwmqjq8IsKePTG3YhZ3BuEG95rPvkHxAxYi6qbYXEEZlioHpOP7sBTaflTRRvYKwQ75laHt61lzyaHTLpBAMjOxLuSg16rfIl9MfcZW6uYVyCKavBBOOTZNN2qcwWs9hYA/HWV1XyZdK6t8PomVD2cjEa/KbEdk5BRKyaajLTGdgNVRA7/zg44jk75cMMjWMH9PgQZD931vH8vYIOptlP+H4tir5wPeFXmL76gRcS564l+XC4H0kwc9GkXZsueoCLxq4xkvqt4mczPsNBVTwx31/Ih5/ivdHbJwr+QKapUsmlquDSk+j42vbhnGs4F8Mf4YyBXloVklfK/gctYtcmbrSG4uxd3C+XF4G9cEMkIc8G7rRt6r5Gr/AtbUqxKJslFyv4JjA3oIYeg54NW9AcvJMVhLLAozaA4XORq5uglpPoNAReud0t2gLKtT
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR10MB5506.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(7416014)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SjY1QlRyZzhLYytwdkprM1JRTzlxVGZROC83L29lSlFud0o5TXVEbXY3RS8z?=
 =?utf-8?B?UDdlMXd0YnZNR0hoR2VRQ1psK3RxcnFsMjVJd3N1MjJyRy9SdG43eG1JeFRI?=
 =?utf-8?B?U054Z2hSTFgzTlA0M01YNkJ1Q1lmaUpCMmJqWi9FV21vOWlzZVBYNkM4VVRk?=
 =?utf-8?B?Q1pLcCtpci9JRU5iZEJrM1FjNTZnQVF2czBFbGx3ZmtwOXJzMCtwbWlSS3Z4?=
 =?utf-8?B?WkVLN3NPVGJseUJBajgwamovenN6OERKWkZiblkyYzdiUWdjTVc5VE53dDZu?=
 =?utf-8?B?K2VJTjZNTkZta05HTmJzLy9TZ0RYMmJDSGhXaVcwTHRZVGxKS21YUkZqZi9k?=
 =?utf-8?B?SFZUTlBndi9vWTc3bjJSUzJyQ0lQV3FDVlpqa2Z6QllDOUZJNXlxc2RlbWVY?=
 =?utf-8?B?T0pRb3ZsaTB2aFlaNmpxRnlpNSs4QXJ0MDM3SVdkWms4emlpYTZXdVZ6dS9C?=
 =?utf-8?B?RGFJKzU3c1d0WERrR25PMzdud0JPdkpjenlrUGhSczh5aXFZRFlDZ3ZFRGRm?=
 =?utf-8?B?Y1pEZ1RCbWJFY3hHZDFVeWpFT1NFcHp4c0lVREVXVTYyMnZDVVdBQ00xbjlh?=
 =?utf-8?B?L3JmWW9meHlkS3pOYTBIdkRkbVk0OU04K24yVWdYUWR2R29aVEFiUWdZTnRC?=
 =?utf-8?B?VTFwallPbjE5V0U0U2FINEFxMkpjNXVnbTRXVG1LYUtENTYxZXFkUkhCaGlT?=
 =?utf-8?B?ZEF4eHA4emRHNktaTEZFdjRvaVU4U1cxL2tPSTZ6c1hjMXdtVytPZEl4TzRx?=
 =?utf-8?B?WXZPdndmd3ptdjVDbStVZXg4UlJraGZVOUVHNmlaNUxESUtLYUo5eG16R3Ru?=
 =?utf-8?B?bHdndjJIQ0k2d1BJeGJmMkFmdzJ3eUd1dVJoRnVJMzZtSm9pUktNQ0laWml0?=
 =?utf-8?B?WUhpNkZIQ2RIQ3ZqMUdXWnl1ck80YW5zR1ZCQytWL0FvM2h4LzdRdThyTDRx?=
 =?utf-8?B?c2hHUk43V0NrNXdZYnBhbnVEWElVVjNvQmNzVktaUEdmaTN2QkFvTmgwem83?=
 =?utf-8?B?TGNSTElsU3VWV3dHcTMvVUZhMXBTeTJtOTdFVmJna2FsY21iRFVydCt1VWFp?=
 =?utf-8?B?TkF3eU5sdjc2dm1STzJZZDU4UytsalJyak9nV1o1QkdZZy90QTFudTRNWHJN?=
 =?utf-8?B?STQ1Y3NpYXFpMVFaa2JkZzNlaG5HVm5SWUtUaW5IN2ZydmlEOGZLb2NCRlkr?=
 =?utf-8?B?NHZrZmpmZjBta1dLbVZ5c2t2QWxielhHb0ZDTzl0cTVrY3FZcHRtMUZKY2tM?=
 =?utf-8?B?N1VlSWMrcjNZUU1qbEVmUStlOUZnak9PK09zVkJNSjhEMmlPQUtSaHlkb3Bw?=
 =?utf-8?B?T2laTHBFbU9OaVk0Z2hWQ0I2dEI3ek9nRElNY1A3SlUrVVF4V3dXYVRiY1Ru?=
 =?utf-8?B?RnZROXpNZC9sdjNrNFQwMENlSmVzQWFCSXRieXBkVUt6V2sxRURIcDc1dm54?=
 =?utf-8?B?RnhlSjFMWWZVQldteU9SMXhwSFVJdCtEdG40ZUYwNitXakhnbGQrTDkrUXJv?=
 =?utf-8?B?YkRJRkNmbzJMaEl4QUJoR2pZbG0xcmNxTHo1U2dXSXBGTFYvRjEyZXlnQm5t?=
 =?utf-8?B?SlYwOWRBZTBUTGUvWlIyVUdKSi9kQW5XWjhadS9wZm5BWklOZml2dlJIbXIy?=
 =?utf-8?B?SkgrbHlWQ1VPRTRjV2xiMFllajFwV3poSTdGajBQbTJUNnVjSENuZUdpOW9U?=
 =?utf-8?B?QkUzM05oSHNTNmtmNnp1VlhYb2haaloycHRMY2lZeGdYTzR4am1ZNlpmTmJM?=
 =?utf-8?B?QS9JMUYreVNwdmdVS1JrM0FjbGFQVzBkWkk4R1FQMVN2SFRJMjV2OWlvVjd0?=
 =?utf-8?B?YVllcXhWRTNITXVWK3BIN0IvYW16dzFNVEZtSlFwVGhzYlpSeXdXbDdYTi91?=
 =?utf-8?B?Smttd002RlhCVDBhbGJvdWxYVGtnSzJHVkhxbVlXVXhaN0xNdEVvZlZVa0NK?=
 =?utf-8?B?cDYyc1B4Q0VTbnR3UWU1NUZZYVc2TTJ3SnZIRGZqUDFZd0pLL2kyYVBPVmxl?=
 =?utf-8?B?YXhsK0Vteit0dmdBdVA1R1dlRnZRK2V3UGsyREw4UUtKOVpQR1FDV3E5VnVq?=
 =?utf-8?B?VjlsNEY1cGFRYWIrS3RoSXdkNm9HNlJMY1BueUlHQ1BNVXRlUU1JN0lKaWNv?=
 =?utf-8?B?blZ4ZURXSXV5WWd4bytpR2JKQ2tzNGkzbC9jYTJXbTN0UHdzZ0Y5VGppZkVD?=
 =?utf-8?B?bzUwR29sQTFWMHpGYXhvbmhaWnk5THRSVDJRb0Rra0FSSmF1WVZEcWlPZEhW?=
 =?utf-8?B?NFNPSnlwZjhoVnFYTjBCUmhYWEg2SWtGN1EzaWVRUXRyNThVKzNEa2ZUcjc3?=
 =?utf-8?B?cjJ2Z3pVSm5DWUY0RHU2dEhuTGV3LzdMRUtFcXNEdExtTmlzbTFIZz09?=
X-Exchange-RoutingPolicyChecked:
	FFH+q9ugz1n2JC4N973qT9qdGmYso4vcQ06Dr/jJcOCs2xDvisTZOa0Ot1v/iZCZxw94BULQUd8+9o8aAfh52wyNqVkXULvhaf0rAAz9I29sU0pXOduZCcvsbbEb+mHsz4fw1v5UVS9XcZLECFn5KhGRl6ibQxUipBljpY6PWTvZhvQtT/kk2Xm5zoGxxfrlwTQ6sutUFiulJhzzipNemnfAg5uBGWzZ/gFx11CUvpTUJrRImb4a7PC3Qk0HSU2Eiv1MbQKV8udbNYL9KXSPT8T5q2h0c3A6gslsCu5ABc901HBdFaROBgoYYhnHC2Px5NC39ZANJZ1j88NGKDknxA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	LAzsvUM4N/2Ua5fJFUh3nDNWz2bK5avyRxn5N6iZhcM1P8Yul6Nfo/ShSZ47Q2cxa+GaIE/Nv6r9IQrfU4DwxwyBJnWSLR/h0Y5dqvyXnVN7T+LnSNUVdZTDSqOJeio63SPfV/rOaDdrV0VnyNkk+c91mIk94AULChEeM0STfte5sfIRs+dkQBmBYl56LX+ZDXQdHJFbmE985LAYgT6Wmhh1HLPJgDoYb28yWYcUsqPblCFow+a/gYgXM2gRL46ZI/JlGg5rBbhCHUjgtB1bRvHDMucKUANIIftpjO6MBwYr4XHs/g6c6UuskO2my+E9f8h9+8y8H0z1NoZ8Rj9CD4/p2YK+L4lCVqI8p0/3hLpawmkPTpW1hz6x/ykERQoLGKrpdmqX/CGEMN2CSzCeEuPfBgWmbJE+LaJwsxvBIPLMpXV1Rq5p9hOqpUgyeV9gNYu6fAPPS5eTbyTWFTnNdh9F8oQpOr9mFZhaF71mGVKZKxvHsVjTRwVVFt+QhAz9AGJlMA1+pIkOc1SZfhY5jgV3IYgaxwHfMjNgEKualSpIJcfwGrKwv/1mjrDt4RZs0nGI5dr68TZDLAVoLh9BTyWq46H/s9RXog/OQ27EJl0=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 990dcb28-6a24-4636-d1f8-08df509dd6aa
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB5506.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:58:15.3401
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ee5HDYE5dnio8IE988RGnN1ecciB5YvjS1FZM9cC2CDijnQiqQsaaavsTKglKeB+K3M0vOnj8NTEw5wSY5JXGg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR10MB6979
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_05,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 adultscore=0 phishscore=0 malwarescore=0 lowpriorityscore=0 mlxlogscore=999
 spamscore=0 mlxscore=0 suspectscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2611040001 definitions=main-2612020071
X-Proofpoint-GUID: SMRjGRRQXptZw-RL8BY3wM0rbzrIM0Dt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MSBTYWx0ZWRfX0puGSwWR1iWc
 KFdwHKSUpZ6E+dGoFFXUdEWVm9DVM8Ihg9ehEyRzOWA1gCwfkPZ9zEiDTsXRSaz7iegkGMbKWQX
 gVWrUrDk7OLo5PZOlGrsDggpNhGhLYicvMMqTiSy83hx1oA8kTDZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MSBTYWx0ZWRfX9eGZUwbnlphl
 hhFWIlInnDNbBtqSDZyG+3OOXK9l6vgiTjWUeZx4uOQsbRsczsUHhz0X946MlCu0F06Bx3JN6DM
 mW8TdsjQvJQclWvIdtsJtQtS8VA3c0aOkGSJIdO1jjD40Vpdshdp8ufoGwS4LBKUaVXCZNDEOvY
 WOzvVEoHNysKVFO3RaEgRcfCb2d2MuQ4wem/BOopWujp6vjYD6xP5fKa5d8Ltpmp/qPGsw+CJfY
 JDN20OWLGHISroHg6Nh4Qpon0Ebf/s5yxQwUVs1iivriyL+JOKSJWzE2bb+fYwbYatTBhMiOvHM
 bpBYk8y/jL5VQW7fxz7eyo5TSSDnHHvqQ5DTNNAdYs4OQiVCCIHh6QqNJ57Xi0YzrJ/xtEJyZ97
 mm/wZGDMUOY5MRbUyMb/ArRHJBpA6hsJ7dk+vjRGyFdUSZ06QYr1/sciyglYYG8qInoe2fCtHRU
 L0mxT6D61pT57fKQw+jgQrFWHxXFan6Fct+NLeIA=
X-Proofpoint-ORIG-GUID: SMRjGRRQXptZw-RL8BY3wM0rbzrIM0Dt
X-Authority-Analysis: v=2.4 cv=W5KtxhWk c=1 sm=1 tr=0 ts=6b105c41 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=o5oIOnhZENCTenyL_yNV:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=20KFwNOVAAAA:8 a=FErXW1Wgc4fdCTyhAtYA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf
 awl=host:12101



On Tue, Dec 1, 2026 2:18:53PM -0800, Michael S. Tsirkin wrote:
> A compliant driver never has more than vq->num buffers in flight at
> once, so a batch accumulated before used->idx advances never exceeds
> vq->num.
> 
> Reject used count > vq->num in
> vhost_add_used_n()/vhost_add_used_n_in_order().

Only regarding the out_out_order case, may I confirm if this patch is still
required as the below one is already available?

vhost: split out-of-order used ring batches at every wrap
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=5570a998b884c988dbe105430d7e2d8e9411e37e

Thank you very much!

Dongli Zhang



> 
> Cc: stable@vger.kernel.org
> Reported-by: Seohyeon Maeng <bioloidgp@gmail.com>
> Reported-by: minki@morningstarsec.dev
> Reported-by: YanXin Li <fadouse@pm.me>
> Fixes: e2b3b35eb989 ("vhost_net: batch used ring update in rx")
> Fixes: 4afb52c2af44 ("vhost_net: batch update used ring for datacopy TX")
> Fixes: bfcde6b64769 ("vhost: fix dirty logging for in-order used ring entries")
> Cc: Jason Wang <jasowangio@gmail.com>
> Cc: Eugenio Pérez <eperezma@redhat.com>
> Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
> ---
>  drivers/vhost/vhost.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
> index d1831f4e09981..a00151932e4e5 100644
> --- a/drivers/vhost/vhost.c
> +++ b/drivers/vhost/vhost.c
> @@ -3181,6 +3181,7 @@ static int vhost_add_used_n_in_order(struct vhost_virtqueue *vq,
>  {
>  	vring_used_elem_t __user *used;
>  	u16 old, new = vq->last_used_idx;
> +	unsigned int total = 0;
>  	int start, i;
>  
>  	if (!nheads)
> @@ -3189,6 +3190,12 @@ static int vhost_add_used_n_in_order(struct vhost_virtqueue *vq,
>  	start = vq->last_used_idx & (vq->num - 1);
>  
>  	for (i = 0; i < count; i++) {
> +		total += nheads[i];
> +		if (unlikely(total > vq->num)) {
> +			vq_err(vq, "Added %u > %u used heads\n",
> +			       total, vq->num);
> +			return -EINVAL;
> +		}
>  		if (vhost_put_used(vq, &heads[i], start, 1)) {
>  			vq_err(vq, "Failed to write used");
>  			return -EFAULT;
> @@ -3245,6 +3252,11 @@ int vhost_add_used_n(struct vhost_virtqueue *vq, struct vring_used_elem *heads,
>  	bool in_order = vhost_has_feature(vq, VIRTIO_F_IN_ORDER);
>  	int r;
>  
> +	if (unlikely(count > vq->num)) {
> +		vq_err(vq, "Added %u > %u used entries\n", count, vq->num);
> +		return -EINVAL;
> +	}
> +
>  	if (!in_order || !nheads)
>  		r = vhost_add_used_n_ooo(vq, heads, count);
>  	else


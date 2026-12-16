Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797464825;
	b=XFQrW96vZx2nn+TeTUHPYQ4w8OReBpv45D27d8F99YcAA+MZC8fE1epJoHRLvUpPHPK/
	 LVrcplN+17+8SEE7ixs41Y9DPfhdhLjMGpYDTvawDJxUEl1CAmQPhPJZM7E540tpq18Vq
	 OvGRA2VO3iTZnhFl0sJXa6EKH0P+4GhwrOvOIEv7DOaJ6DX0nwMuW6qy9VjPstlww1TxZ
	 FRIt35QZe4r82d38cas2QVIwCT/oBDwb/HxgZJY6wdcjQsBSRQb9C55QS813OoeiaMlZF
	 Ue7JDlPNzt3MohXA/8Nkj3rO8vBFNzA+cTNe5XzjWXvHedpwLzuYKzPDEFGLkOhsCqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464825;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:user-agent:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=NKZmWgxKfrP8a52WFQBIXAsgYyqzi6hn2I7hZZwtosI=;
	b=4LpaZNI4wj+PRbh5R+yOQArcwZiRLnJR7jUGsPlBeL/k1boZAmwlNJJXixyjYrV6oRDc
	 Fiyv6u9pKwKckSl6Ay8IhXjRo8FWsWJd4kk47aH33iNYk6bZaRS5Bd8kuBq+3hUpNbfcA
	 jaPb/J9K0VipxERMwIKz+qz6zT+ww3SmgK8KI0xi6k4KuJlBGaoOBlnir3S0d/JOWvSI4
	 CtiLTOuHPkNxgTZGosMoG3jWhztO9zXuWtdt0RFDobA3EQXRqGpTU+wd2XWRueL5b14aU
	 f6Q5WI53H3MRg44MaMN+GS5AqMpkXCEW1aWJnfg1VjSK9uZ/eQ0bBnzKX9S3bcAk2xQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G5UjeEzx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1146606A320;
	Wed, 16 Dec 2026 23:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1146606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G5UjeEzx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797464824; x=1829000824;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=NKZmWgxKfrP8a52WFQBIXAsgYyqzi6hn2I7hZZwtosI=;
  b=G5UjeEzxISufqKyqarxu9N+M8+Te2TRAFdwa9s7xxuAWdz6L67OKX9ij
   2SKp3V3nxuEUAtJZq6ntgx1+hJF0fW9UtdikgDgucoK9OjZKN6Bj51qsS
   pvDdORcpqNqGoyc54k87jTO13Il0kBo1x/z58Fea/epqGrQ0TZRo+s8im
   ViRaxJ+IaNGG2z7MZC+SglxvebF6XoTLnb5wAEkFiISaiyHFcae3MZ2Nd
   e3iaJZKxVxsTZ32bXOCRBVFHQNhh5RRhVjZEhNWkNCBPpPD5p1Vu3W9U0
   4bizzYdcKk3vHlMmpSk5W77tQmV/yWrRk4cua8uMBi3BA26a2EbeNRpif
   A==;
X-CSE-ConnectionGUID: EV6Ny00pQayMJOtezh6qzQ==
X-CSE-MsgGUID: NGEZiTwTSoOJCJaSqXfPlA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6522605"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6522605"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 15:47:03 -0800
X-CSE-ConnectionGUID: QlhX6VuZSGmwShgH0WvazQ==
X-CSE-MsgGUID: 0tMdAbHPQImnnXMMcaw9MA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17445196"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 15:47:02 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 15:47:01 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 15:47:01 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.9) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 15:47:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qhe6Jjp9Nr7Yjb132qZMh6XA1gZBFVI98o8u/gXHNoQnRrpFcnb2aPeFZ65ihmqi/GlJ1kFMyAP4fe4HcDr3NRgvL32DdoE7g+0/K2OB7MWkFDA4uHavzcquaWB5Uuca3RK4lQ3yfcvQlKyeo3AUChEqJx2DZG/o3fncxaXg2oKKG2GjJcf09Gzmy2HrkZo498NYElSJ0DaQTSu0EiJXMyGsYuL8+Mh6bDkv9DyXXZ/ZRm7fdLkJqIRsYMNZUs9cmc47859E+4599yUc9uJt5TCvyFlRxsPoBGvxCzvvJaj2P3MSjeYP7SDfQ6OKt8WBqG6+sLJbh0SdKPRG9/usQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NKZmWgxKfrP8a52WFQBIXAsgYyqzi6hn2I7hZZwtosI=;
 b=bBtjsvxGMl5NLTX8SQ0rvyEFMB0dpxTTMp6zMzepogygHOPqooqmYkEbhtOrk22AdsSjlpidtSWzP++D2BDG1dS7yS7JMScdqotj9oqwzccDjxA256rVPZUJ8kU5p6sLo6rIwzKWlpXIeqPYv9fSJ8GFQue9pzBQGSTiNlhp0vUeTV/cO6qH5PzQgFQcbcP8jlKYRI9XRMhFI4B/BTFQQUO1WlAV4Ob5FNzhe7hPdMwIak7XypSBvw65an3DTxN4uRlUnzICuX9Nv9gQlV6im54Fh6OnAzqC/kSHpXL3sDCQPHVMulguOURacxi5yWqGtX0Z3K9SnCHKz48s+bQ7Tw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from BY1PR11MB8053.namprd11.prod.outlook.com (2603:10b6:a03:525::18)
 by PH0PR11MB5176.namprd11.prod.outlook.com (2603:10b6:510:3f::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 23:46:52 +0000
Received: from BY1PR11MB8053.namprd11.prod.outlook.com
 ([fe80::a0a8:36ec:3048:e91c]) by BY1PR11MB8053.namprd11.prod.outlook.com
 ([fe80::a0a8:36ec:3048:e91c%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 23:46:52 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "tglx@kernel.org" <tglx@kernel.org>, "longli@microsoft.com"
	<longli@microsoft.com>, "luto@kernel.org" <luto@kernel.org>,
	"alexey.makhalov@broadcom.com" <alexey.makhalov@broadcom.com>, "Hansen, Dave"
	<dave.hansen@intel.com>, "dave.hansen@linux.intel.com"
	<dave.hansen@linux.intel.com>, "ajay.kaher@broadcom.com"
	<ajay.kaher@broadcom.com>, "jstultz@google.com" <jstultz@google.com>,
	"Kiszka, Jan" <jan.kiszka@siemens.com>, "haiyangz@microsoft.com"
	<haiyangz@microsoft.com>, "kas@kernel.org" <kas@kernel.org>,
	"seanjc@google.com" <seanjc@google.com>, "pbonzini@redhat.com"
	<pbonzini@redhat.com>, "kys@microsoft.com" <kys@microsoft.com>, "Cui, Dexuan"
	<decui@microsoft.com>, "peterz@infradead.org" <peterz@infradead.org>,
	"wei.liu@kernel.org" <wei.liu@kernel.org>, "daniel.lezcano@kernel.org"
	<daniel.lezcano@kernel.org>, "jgross@suse.com" <jgross@suse.com>
CC: "mlichvar@redhat.com" <mlichvar@redhat.com>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, "Ostrovsky, Boris"
	<boris.ostrovsky@oracle.com>, "mhklinux@outlook.com" <mhklinux@outlook.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>, "thomas.lendacky@amd.com"
	<thomas.lendacky@amd.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "bcm-kernel-feedback-list@broadcom.com"
	<bcm-kernel-feedback-list@broadcom.com>, "dwmw@amazon.co.uk"
	<dwmw@amazon.co.uk>, "tglx@linutronix.de" <tglx@linutronix.de>,
	"dwmw2@infradead.org" <dwmw2@infradead.org>, "nikunj@amd.com"
	<nikunj@amd.com>, "xen-devel@lists.xenproject.org"
	<xen-devel@lists.xenproject.org>, "linux-hyperv@vger.kernel.org"
	<linux-hyperv@vger.kernel.org>, "vkuznets@redhat.com" <vkuznets@redhat.com>,
	"virtualization@lists.linux.dev" <virtualization@lists.linux.dev>,
	"sboyd@kernel.org" <sboyd@kernel.org>, "x86@kernel.org" <x86@kernel.org>
Subject: Re: [PATCH v6 10/51] x86/tdx: Force TSC frequency with CPUID-based
 info provided by the TDX-Module
Thread-Topic: [PATCH v6 10/51] x86/tdx: Force TSC frequency with CPUID-based
 info provided by the TDX-Module
Thread-Index: AQHdJfxz4MQysRGyiEup02T1SIbDt7dg1ZYAgABN4QA=
Date: Wed, 16 Dec 2026 23:46:51 +0000
Message-ID: <672767b22275e8af5c61a689edf9551611f79ef4.camel@intel.com>
References: <20260806233609.212337-1-seanjc@google.com>
	 <20260806233609.212337-11-seanjc@google.com>
	 <17e4a8d3-a25e-4939-b3cc-9ac82bce9aa1@intel.com>
In-Reply-To: <17e4a8d3-a25e-4939-b3cc-9ac82bce9aa1@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BY1PR11MB8053:EE_|PH0PR11MB5176:EE_
x-ms-office365-filtering-correlation-id: 876b05e0-0727-4dcb-e271-08df5bcedbf4
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|366016|18002099003|921020|38070700021|22082099003|10067099003|261021121427099003|261026121527099003|261022115727099003|261028144727099003|261026140227099003|261102123227099003|261022105027099003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info: UrEuSXue1F8HGtNXcpb0FdQc4/ikQcjpyHtzwEHTr7CEMigk/1VaWduE9FwNg6b5Jn2NVbO1KF57xxGfWNIop9K+ujApZkWjGj0CeHGX0QZa31SnbSnvSW60orO+2lZOb8B39EMDQZzcX6jXvnnNzTTpM1UFhlOi1cVkV8Sd96oyrSZcdvasXHBzrm3hg9HkSm/ORRuoJCkw8E02JuTQQ2TADLP5oo/1G5elgP7G93GjcEUEMRSmSXsUsvtH+SIr/qsES2c4EG9xz0BUpDo3ah8dRk7G1LX/MX75E3a1Jm57DlMBFGLOK7yUZIBnoSibq1U9pQsBJmkeSVWYXqOlpZoFZCCv8YgCtqy9da99VpBXqeQwX0iDEDCsZEKS3mdJdSUgLx85+WDZrZRbdf/pEDG/F9dZPSvTHak32SmPNfEEiuwYmW/rpjp2fX34vnR/UziG/hfksKTKrbOzHTxkqxac5y67gkN6CXzawwO5eJoadzAJNPmfjRC7PEVEFLpvQC1zb5RZzE5+PxMxfu7gOkUe6jbhQt2LWJ77C8i7YIlaJTq/vrq/sDVonV+PJgqCsD9Ps4QHZaqCNgz+W2uu6xkvYQjpKlh9yeRo8f9xyYMgUxp7H9y9i1CR0xA0jmb2+2+shqFDaSPZiCab1fCxo1tu9QSRIRkgwRGtGDOgiNE6pNz3X/6h7puz0NISE/ega3byHVoCzN85tyhRfV3QeyxJ5iHvhRl83KGydWLVdpg=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BY1PR11MB8053.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(18002099003)(921020)(38070700021)(22082099003)(10067099003)(261021121427099003)(261026121527099003)(261022115727099003)(261028144727099003)(261026140227099003)(261102123227099003)(261022105027099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?eTZ4MXZvS09LUGFLUUdmenFGMXEyaG0xQm5DdVJIQmVSUzJpbkY0WUJsd0hz?=
 =?utf-8?B?d2l6aDNpYnA2b3p5T01SVU1YZHJWYWxDaVlXRkdWWXUwaFFLK3VYTzdVMG5s?=
 =?utf-8?B?aWdkWW0vb3FJVHJPUXA0cjF5dWdHdFBDc09GR3poYzh2ckJJL3VORzRUZEVl?=
 =?utf-8?B?bzNFTkRzdTJMeEVJTmQ1ZEZTZTZtNFQzREVENVZUSHN2K01ZejRkRGJJUW55?=
 =?utf-8?B?UjRKT1ZnV2o3TjM2M2xib1NseGJIV1htSkhtOTFOdFFYQ0QvQ2NXalJPQkFt?=
 =?utf-8?B?MFhDaWtwRURiOGFZdk83eUhvSjFpUmZ4T3Nya0tVQXhieGJDOEFvUTFJNjlH?=
 =?utf-8?B?L0RueTZXdHJPMm43MXRsNVdyM2xyRGFNT1oxL3NNUUpGWjlYd2czNFJrVHBT?=
 =?utf-8?B?a0hxOVNCV0dwcWRiR1ZCaUNpdDZ3ei9aeEYzS0hGVXdUMmZ0bEIydUNCeDVP?=
 =?utf-8?B?RW1LcWMvQkFwNHRrRnJaRzREaFQ1Y1o0UUZDNDJIbit3K0NnZU5mc2Q5dWJT?=
 =?utf-8?B?cGhlLy9WYnNWbXJxY2lsM0MvNXY3bGJjOWljeTFNVEFFUTJIRUxGV3JhK29q?=
 =?utf-8?B?MVgwTVdGYTVYS0Mwbm1EWEVSRTlCWUxOMnVwWG9nSjBYVFNwMHlFMmhCSEt6?=
 =?utf-8?B?VnhUTUZVaXBOUERwN2JFTGI0dTVpdlNLZE5vZTV3bytJNDByRW05RERNNWVN?=
 =?utf-8?B?cHVuMmJWRU9kbXRpeGlxN0JlRlVkM3dWbHhLblpVeER3eWRlZi9oNTFCb2F4?=
 =?utf-8?B?SWNtMkJlcmdXd3RLcWhKVnBsTDNSeHlUWXI4TnAxbzBCTGJRSGVMeFJDb3dk?=
 =?utf-8?B?SFpidG4yaStlaDlCekRrNnJTTlVmNzVzbnJ4STZUa1JKNlNwQUdWZ01hQ1kr?=
 =?utf-8?B?dHFhbU9VbkZtMEY5QTVvV0tyOFh5Q0JNREFTajNLeCtiV21qWDRkeTc4V204?=
 =?utf-8?B?bnVncVJpSi84TWdtM1E4R3hpOEZYTFhnYTRwc1hXZTFWTmtWYi9QNHR1VDMz?=
 =?utf-8?B?dS9odkNmaDVZeE9VS0FPRHZVd2FVTlNSQ0dKb1VHRUFzQ2RiV05qOFp1RWpa?=
 =?utf-8?B?M0ZrcTduZlRNckdnWmVLUVVDMXQ3bWdtczhKVHBHWlNvQzFWM2w3bGViODZo?=
 =?utf-8?B?K3dzSUFXei9vRFVJanAxY3lTako2TFR4NDBSUWxucjFQUU15NWQzUm5IZngy?=
 =?utf-8?B?dkg2Q1dMTU9PQkdRQzUzWVVBZVlaYTk0QWJORzRjSk9PWktkYmtJWkZNNEVM?=
 =?utf-8?B?S25QbmtXZFk4U2tOUFJFa2lRMDl4bmduTkxVVjVzT1BDNHl0T2Q5Q3VkMDNy?=
 =?utf-8?B?MkpGcFcvTGxjdnVaemk0MHNENU9wc2xZbXhHaFk2NDRTYmxLaTlyMU0rRk54?=
 =?utf-8?B?MkVtN0NEUVZ6cGpYdkpBV3NjTlVrbHVpRVhvY0Q1T1l1dE9TYTN2d1RaNXlF?=
 =?utf-8?B?cFhHdFo0Y1QwZTJRaWxOSEMzR3R5cXpQWXFUYnd0K3hWcEFVbVJqK1hUTFNT?=
 =?utf-8?B?RWYwRmZMQWpDcDR4RXlhR2lQWWVXY0RkSitlWHU2dVduakI4enV6Ti96L0F1?=
 =?utf-8?B?L3lYWmpvVUFtMFViZlI0Rm10aldXaUM2R25YeWNpK0lhUGFLVWRkSDhXcXNX?=
 =?utf-8?B?TkhsdTdpMEFTTEVYTGtPQmJWbkJvUGh1MjVDaVVIb2dkdTdwOUdRTUIxbndj?=
 =?utf-8?B?V28ySHRjVWd0T0F3T3pLQTE2NjJzbWx3a3Rra0JxL20yWDdHWmJYczVTYzlT?=
 =?utf-8?B?czhjd1ZYbkloQWdTU0lSc09qanAzSExDRy9KVGlqemVLZTBianZlTVFiSUtY?=
 =?utf-8?B?SGNRcXBWN2daOTd0Qk5aTkZNUSt0eVNjbjNlamRrK3BtVjZ0L25ucXhKRHYw?=
 =?utf-8?B?T0pYeTZpUG1MSThzK1NSOE9vM1pjdFB5MEtGTWszeUtWWndLR0xyd2g3TDdG?=
 =?utf-8?B?VUZvLy8yL2hJMEh4eWtPV3pSYkd5ZmJHN0RtSGxuQXB0ZmJpdk5iRVphYTBh?=
 =?utf-8?B?bzBQWlQ0VnUvZEJGaHRMV0o4VXEzT1pETFRyb2xLT2Y1Q29zT0RFcWpVRWho?=
 =?utf-8?B?dXN2dU1sTU41TjdCaVMra2JyS2cwaEhBMHNlbDB5SGFQRVh5OS9LMzhROGVv?=
 =?utf-8?B?dVRnQUljb3JuMmNFUXRpZXdHa1hDRXZWMW80c3pQaFB2VExDUmgzb1ZlbU1X?=
 =?utf-8?B?T0JQSEdOUmN3bVlWdzJoTnNWTk5rNUtJVUo1VVJyN3pXN1ZwejNLY0RrUUpY?=
 =?utf-8?B?OUZDS0h3RUpuQjl3dFRDTE81OWNIUDd2U1phNWtCSFlvOGthQ0E2cllEOXMr?=
 =?utf-8?B?ZW1mWVg3ejdKRW00bW1RaUV4eGh4NG5TR0IySVJkT3ZYbGJ4S01wVUlGSVgx?=
 =?utf-8?Q?Wy0MpppxLJxPCmD4=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <5C41F482B17C4646B4CA327C321316E8@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: oDgZVrYfYv7f8+xGZAskb7hhp1n5CMtC+pZj5GbBkdLn4ZG+BihekGMZGVKHJV+caZuC5UgLofasPGNV5U1iWIbpjLcmT9+qR27UeT+JM2viRPBTFeiQzJYJC/oxJuG+bvBA5YUZ2kkiVom9id8+dy837OV58v47B8zYMA09ddgRHFJUcGQqdpNc07fU6jdMoLiGy9ECu8foFdM1Ej2719vxV/lGO7ySiN/CgVnaos5Ircp6d5sS522VLzkALlPYv+OO7ZTyKXqM4/wmFueBAn3sBeAmiQ0+OjQAMdXUFo959mCtFrqp0s7kERfmfT3rzPkxJRjd+CGak2pXT6g+Ng==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BY1PR11MB8053.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 876b05e0-0727-4dcb-e271-08df5bcedbf4
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 23:46:52.1341
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: x4rdSdPa7KaYqWMBigVShAzZ2ay/VuwX8KqQicjXZPRoehTHEyOY0yMELZnkaLqS+uAAvVsoeYkBUw4xrZERsTgfCmS95Ht77r8OfTmyXDE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5176
X-OriginatorOrg: intel.com

T24gV2VkLCAyMDI2LTEyLTE2IGF0IDExOjA4IC0wODAwLCBEYXZlIEhhbnNlbiB3cm90ZToNCj4g
SSdsbCBhbHNvIGZyZWVseSBhZG1pdCBJJ20gcmVzb3J0aW5nIHRvIGJpa2VzaGVkZGluZyBiZWNh
dXNlIEkgZG9uJ3QNCj4gZGVlcGx5IHVuZGVyc3RhbmQgdGhlIGNsYWltcyBpbiB0aGUgY2hhbmdl
bG9nIGhlcmUuIEkgbmVlZCB0byBzcGVuZCBzb21lDQo+IG1vcmUgcXVhbGl0eSB0aW1lIHdpdGgg
aXQuDQoNCkxpbWl0aW5nIHRvIHRoZSBmaXJzdCAxMCBwYXRjaGVzLCBpdCBzZWVtcyB0aGUgZ2Fw
IGJlaW5nIGFkZHJlc3NlZCBmb3IgVERYIGlzDQp0aGF0IHdoZW4gbm8ta3ZtY2xvY2sgaXMgKm5v
dCogc2V0LCB0aGUgaG9zdCBjYW4gbWFrZSB0aGUgZ3Vlc3QncyBjbG9ja8KgcnVuIGF0IGENCmNv
bnN0YW50IHdyb25nIHJhdGUuIElmIHRoZSBndWVzdCBpcyByZWx5aW5nIG9uIGt2bWNsb2NrLCB0
aGVuIHRoZXJlIGFyZSBvZg0KY291cnNlIGxvdHMgb2Ygd2F5cyB0byBtZXNzIHdpdGggdGhlIGNs
b2NrLiBCdXQgaWYgdGhlIGd1ZXN0IGhhcyBrdm1jbG9jaw0KY29uZmlndXJlZCwgdGhleSBzaG91
bGQgdXN1YWxseSBzdGlsbCBiZSB1c2luZyBhIGRpZmZlcmVudCBjbG9jay4gSW4gd2hpY2ggY2Fz
ZSwNCnRoZSBob3N0IGNvdWxkIHRoZW9yZXRpY2FsbHkgbGVuZ3RoZW4gdGltZW91dHMgb24gYSBj
b25zdGFudCBiYXNpcyBmb3IgdGhlIHdob2xlDQpib290LCBldGMgZm9yIHRoaXMgb3RoZXIgY2xv
Y2suDQoNClRoZXJlIGFyZSBhIGZldyBoYXJkZW5pbmcgZ3VpZGVzIHRoYXQgc3VnZ2VzdCBzZXR0
aW5nIG5vLWt2bWNsb2NrIGZvciBURFgNCmd1ZXN0cy4gU28sIHRoaXMgcGF0Y2ggd291bGRuJ3Qg
Y2hhbmdlIGFueXRoaW5nIHVuZGVyIHRoYXQgc2NlbmFyaW8uIFNlYW4sIGNhbg0KeW91IHNoYXJl
IGFueXRoaW5nIG1vcmUgYWJvdXQgd2hhdCBwcm9ibGVtcyB5b3UgaGF2ZSBzZWVuIGluIHByYWN0
aWNlIHdpdGggVERYDQpndWVzdHM/IEknbSBpbWFnaW5pbmcgeW91IHdvdWxkIGhhdmUgZW5jb3Vu
dGVyZWQgYW4gaXNzdWUgZnJvbSB0aGUgS1ZNIHNpZGUuDQoNCkZvciB0aGUgb3RoZXIgaHlwZXJ2
aXNvcnMgdGhvdWdoLCBuby1rdm1jbG9jayBkb2Vzbid0IHNhdmUgdGhlbS4gU2VlbXMgbGlrZSB0
aGV5DQpuZWVkIHRoaXMgZnJlcXVlbmN5IGZpeCBpbiBhbnkgY2FzZS4NCg0KSSdtIHNob3J0IG9u
IHRpbWUgYmVmb3JlIHRoZSBob2xpZGF5cywgc28gc29tZSBvdGhlciBJbnRlbCBmb2xrcyBzaG91
bGQgc3dpbmcNCnRocm91Z2ggZm9yIGEgbW9yZSB0aG9yb3VnaCBjb2RlIHJldmlldywgYnV0Og0K
DQpBY2tlZC1ieTogUmljayBFZGdlY29tYmUgPHJpY2sucC5lZGdlY29tYmVAaW50ZWwuY29tPg0K
DQouLi5vbiB0aGUgZ2VuZXJhbCBhcHByb2FjaCBhbmQganVzdGlmaWNhdGlvbi4NCg==

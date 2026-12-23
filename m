Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022948;
	b=oJRYkwktP+hnVbWEp+ao2s4nc4cWJxk9cWIog2qQJAtzBWvOSmHNnKklh+pHNgyb9DLH
	 FY0eSqbyb62Efub8fvAAHFLnOhMw4CS3kwxbarwfzfTw6Wqj+uOHxtSCAiULP8KyQA/bm
	 3+fO26wA+eWneD1a4aMFmePaWzliT5OtyM7QkoaLVABzyH2VWrX4ljEcXObqxy/3cglnF
	 iugQJtOruVdnr7PpYC8By77BN3y5JL7IrdEWaaSZmJYIMaY65gmlMk4Q+EWyn5p63zaFs
	 amObvybJ5GE+onkznbEs7/51viHNRRrFqFbeZJgoH4kqyq+GptnUyUyqm6q2wmUqKNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022948;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=lhjIiMYtdWLn3uprJ8w4+oImYq2VNXu1KbzwS0OONtg=;
	b=DDI2pxanfZUrpwRZ1E3CIZv7nRfgoHrGeT0M4kVmbJqLH5FrUl2G36Jwxs5k4tci7rzL
	 7LIKWCytfYj23y69eaouoYNqZ/7nbnT722LRec7IlXIaJI0FMX5ro1ofcHmsRzXVVD3X6
	 vt2e4NuZLxSTZHVXNPu5I9CQSrCXVjVekHW8EQ7p5YoDWbdWUu6xDWY4lm8M4CPAGHZL5
	 ytYYmDCWtRQtKTHv49VkU+Vsu7F0Q8TpSe0cbQh1lDdkCidUI/y4sLTcsOwMZHLQtyLEX
	 xlUpDUAbIoNw2GXyeCL3RK/RvUDai1l+vseyArl5A2E4CZuxi5QwgNUSb7dIGmY930A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D+YvG3dI;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B12C606A31A;
	Wed, 23 Dec 2026 10:49:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B12C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D+YvG3dI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798022948; x=1829558948;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=lhjIiMYtdWLn3uprJ8w4+oImYq2VNXu1KbzwS0OONtg=;
  b=D+YvG3dIyzjc6Qhcxnz1oly+kFG2wF58DCkieDt+osIxfPmfL4iby+so
   w5TjHYr5z97Dibp2x5vAa0hxeJGLuvdy0mNwA5G1E5rgt7gOJ9wl2o8W1
   GsAiSACX6kbWGad+nX0NMCPqdEIchIRy2KrLIJrlXP5+Kw4+X8KytJEXI
   p6ankZXVPsqn5MOliUUGpRRulcUHS1lczopSOQZAQRGoV6y+yIAbRi/G1
   dz6aLfbWE2TqJ4pJ17YTWoWYwEjomO9eyCeMl/nDJbAahw3D3b2PiWAXP
   ZoKea9aXvnHZ7Os9RPenei1IbJNerf3FsGU2brYr16WkZeDBauY5umBEE
   A==;
X-CSE-ConnectionGUID: tdFpX2xKQwO/S+OawUn7Dw==
X-CSE-MsgGUID: wbVgcrNORNiJUkeDe+TBNw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7067507"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7067507"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 02:49:08 -0800
X-CSE-ConnectionGUID: bMa+vLP7TmKUZaIbacCRwA==
X-CSE-MsgGUID: /AQHANkfSCGLnFOFYBp43A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19967769"
Received: from xiaoyaol-hp-g830.ccr.corp.intel.com (HELO [10.124.240.8]) ([10.124.240.8])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 02:48:58 -0800
Message-ID: <9b413359-7c52-4810-83f8-11631cc87cf7@intel.com>
Date: Wed, 23 Dec 2026 18:48:55 +0800
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 04/51] x86/tsc: Restrict recalibrate_cpu_khz() export
 to p4-clockmod and powernow-k7
To: Sean Christopherson <seanjc@google.com>, Kiryl Shutsemau
 <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Paolo Bonzini <pbonzini@redhat.com>, "K. Y. Srinivasan" <kys@microsoft.com>,
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>, Long Li <longli@microsoft.com>,
 Ajay Kaher <ajay.kaher@broadcom.com>,
 Alexey Makhalov <alexey.makhalov@broadcom.com>,
 Jan Kiszka <jan.kiszka@siemens.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, Andy Lutomirski
 <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Juergen Gross <jgross@suse.com>, Daniel Lezcano <daniel.lezcano@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>
Cc: Vitaly Kuznetsov <vkuznets@redhat.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>,
 Boris Ostrovsky <boris.ostrovsky@oracle.com>, Stephen Boyd
 <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, x86@kernel.org,
 linux-coco@lists.linux.dev, kvm@vger.kernel.org,
 linux-hyperv@vger.kernel.org, virtualization@lists.linux.dev,
 linux-kernel@vger.kernel.org, xen-devel@lists.xenproject.org,
 Michael Kelley <mhklinux@outlook.com>, Tom Lendacky
 <thomas.lendacky@amd.com>, Nikunj A Dadhania <nikunj@amd.com>,
 David Woodhouse <dwmw@amazon.co.uk>, David Woodhouse <dwmw2@infradead.org>,
 Thomas Gleixner <tglx@linutronix.de>
References: <20260806233609.212337-1-seanjc@google.com>
 <20260806233609.212337-5-seanjc@google.com>
Content-Language: en-US
From: Xiaoyao Li <xiaoyao.li@intel.com>
In-Reply-To: <20260806233609.212337-5-seanjc@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 8/7/2026 7:35 AM, Sean Christopherson wrote:
> Export recalibrate_cpu_khz() only for its two users, p4-clockmod.ko and
> powernow-k7.ko, to help document that recalibration is relevant only to
> ancient CPUs.
> 
> For all intents and purposes, no functional change intended.
> 
> Signed-off-by: Sean Christopherson <seanjc@google.com>

Reviewed-by: Xiaoyao Li <xiaoyao.li@intel.com>

> ---
>  arch/x86/kernel/tsc.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/x86/kernel/tsc.c b/arch/x86/kernel/tsc.c
> index bc4348585194..09bf10f322ba 100644
> --- a/arch/x86/kernel/tsc.c
> +++ b/arch/x86/kernel/tsc.c
> @@ -943,7 +943,7 @@ void recalibrate_cpu_khz(void)
>  						    cpu_khz_old, cpu_khz);
>  #endif
>  }
> -EXPORT_SYMBOL_GPL(recalibrate_cpu_khz);
> +EXPORT_SYMBOL_FOR_MODULES(recalibrate_cpu_khz, "p4-clockmod,powernow-k7");
>  
>  
>  static unsigned long long cyc2ns_suspend;

